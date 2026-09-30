From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lomiri.lomiri-mediaplayer-app: Fix tests on slow hardware
Date: Wed, 30 Sep 2026 21:36:41 +0000
Message-ID: <568789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568789
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand *why* this even worked before... Maybe QtMultimedia does something asynchronously to find GST stuff without its own plugins? Or states get flipped while they shouldn't actually get flipped.

This did reliably fail on a 2005 Apple Power Mac G5 though:
```
QSYSTEM: qmltestrunner::Date tests::test_pause_button() qml: AbstractPlayer: 5:The QMediaPlayer object does not have a valid service
FAIL!  : qmltestrunner::Date tests::test_pause_button() property controlsActive
   Actual   (): false
   Expected (): true
   Loc: [/build/source/tests/unittest/tst_video_player.qml(141)]
QWARN  : qmltestrunner::Date tests::test_play_after_pause() defaultServiceProvider::requestService(): no service found for - "org.qt-project.qt.mediaplayer"
```
- First warning is from [QtMultimedia's `QMediaPlayer::play()`](https://github.com/qt/qtmultimedia/blob/v5.15.19-lts-lgpl/src/multimedia/playback/qmediaplayer.cpp#L920-L932), due to its `d->control` being a `nullptr`
- I *think* the code that would set `d->control` is this bit here in [`QMediaPlayer::QMediaPlayer()`](https://github.com/qt/qtmultimedia/blob/v5.15.19-lts-lgpl/src/multimedia/playback/qmediaplayer.cpp#L597-L608)
- `d->service` is set to the result of `QMediaPlayer::playerService()`, which is right above this
- [`QMediaServiceProvider::defaultServiceProvider()`](https://github.com/qt/qtmultimedia/blob/v5.15.19-lts-lgpl/src/multimedia/qmediaserviceprovider.cpp#L830-L839) -> [`::pluginProvider()`](https://github.com/qt/qtmultimedia/blob/v5.15.19-lts-lgpl/src/multimedia/qmediaserviceprovider.cpp#L670) -> [`QPluginServiceProvider`](https://github.com/qt/qtmultimedia/blob/v5.15.19-lts-lgpl/src/multimedia/qmediaserviceprovider.cpp#L307), whose [`requestService()`](https://github.com/qt/qtmultimedia/blob/v5.15.19-lts-lgpl/src/multimedia/qmediaserviceprovider.cpp#L319-L442) method gets used - end of that function is where the second warning is from
- [`loader()` is `QMediaPluginLoader`](https://github.com/qt/qtmultimedia/blob/v5.15.19-lts-lgpl/src/multimedia/qmediaserviceprovider.cpp#L303-L304), which appears to be [a class that looks up plugins on the system](https://github.com/qt/qtmultimedia/blob/v5.15.19-lts-lgpl/src/multimedia/qmediapluginloader.cpp): Passed `location` string is `mediaservice`, second warning is about no `mediaplayer` being found, and `${libsForQt5.qtmultimedia.bin}/${libsForQt5.qtbase.qtPluginPath}` has a `mediaservice` directory with a `libgstmediaplayer.so`

Ensuring that the QtMultimedia plugins are available during the `checkPhase` via `QT_PLUGIN_PATH` does fix the warnings & makes the test pass.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] powerpc64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568789
base-commit: b67745279f5c7dab5aa13120593fd27d3ee08806
