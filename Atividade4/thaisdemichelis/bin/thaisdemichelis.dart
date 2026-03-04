import 'dart:io';

class ManaInsuficienteException implements Exception {
  @override
  String toString() => 'Mana insuficiente!';
}

abstract class Lutador {
  int vida;

  Lutador(this.vida);

  void executarHabilidade(int escolha, Lutador alvo);

  bool get estaVivo => vida > 0;
}

class Guerreiro extends Lutador {
  Guerreiro() : super(100);

  @override
  void executarHabilidade(int escolha, Lutador alvo) {
    if (escolha == 1) {
      alvo.vida -= 10;
      print('Guerreiro usou Soco. -10 de vida.');
    } else if (escolha == 2) {
      alvo.vida -= 25;
      print('Guerreiro usou Espadada. -25 de vida.');
    } else {
      print('Habilidade invalida.');
    }
  }
}

class Mago extends Lutador {
  int mana;

  Mago() : mana = 100, super(80);

  @override
  void executarHabilidade(int escolha, Lutador alvo) {
    if (escolha == 1) {
      alvo.vida -= 5;
      print('Mago usou Cajadada. -5 de vida.');
    } else if (escolha == 2) {
      if (mana < 20) throw ManaInsuficienteException();
      alvo.vida -= 40;
      mana -= 20;
      print('Mago usou Bola de Fogo. -40 de vida, -20 de mana.');
    } else {
      print('Habilidade invalida.');
    }
  }
}

void main() {
  Map<int, Lutador> arena = {};
  arena[1] = Guerreiro();
  arena[2] = Mago();

  int turno = 1;

  while (arena[1]!.estaVivo && arena[2]!.estaVivo) {
    print('\nTurno $turno');
    print('Guerreiro: vida ${arena[1]!.vida}');
    print('Mago: vida ${arena[2]!.vida} | mana ${(arena[2] as Mago).mana}');
    print('Habilidades - Guerreiro: [1] Soco  [2] Espadada');
    print('Habilidades - Mago:      [1] Cajadada  [2] Bola de Fogo');

    try {
      stdout.write('ID do atacante (1 ou 2): ');
      int idAtacante = int.parse(stdin.readLineSync()!);

      if (!arena.containsKey(idAtacante)) {
        print('ID invalido.');
        continue;
      }

      int idAlvo = idAtacante == 1 ? 2 : 1;

      stdout.write('Habilidade (1 ou 2): ');
      int habilidade = int.parse(stdin.readLineSync()!);

      arena[idAtacante]!.executarHabilidade(habilidade, arena[idAlvo]!);

      if (arena[idAlvo]!.vida < 0) arena[idAlvo]!.vida = 0;

    } on FormatException {
      print('Digite apenas numeros.');
    } on ManaInsuficienteException catch (e) {
      print('$e O Mago perde a vez.');
    } catch (e) {
      print('Erro: $e');
    } finally {
      print('Vida atual - Guerreiro: ${arena[1]!.vida} | Mago: ${arena[2]!.vida}');
    }

    turno++;
  }

  print('\nFim de jogo.');
  if (!arena[1]!.estaVivo && !arena[2]!.estaVivo) {
    print('Empate.');
  } else if (!arena[1]!.estaVivo) {
    print('Vencedor: Mago');
  } else {
    print('Vencedor: Guerreiro');
  }
}