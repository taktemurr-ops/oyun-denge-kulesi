import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_denge_kulesi/oyun_denge_kulesi.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(dengeConfig.title.length, 33);
    expect(dengeConfig.tagline.length, 33);
    for (final s in dengeConfig.tutorial) {
      expect(s.text.length, 33);
    }
  });

  test('bölümler üretilir ve bot tarafından geçilir', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(dengeRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: dengeId, optionalMechanics: dengeRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(dengeRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
