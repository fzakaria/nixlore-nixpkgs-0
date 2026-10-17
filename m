From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] musescore: remove unused libjack2 left over from MuseScore 3
Date: Sat, 17 Oct 2026 18:18:20 +0000
Message-ID: <575349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575349
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper puts `libjack2` on `LD_LIBRARY_PATH` because MuseScore 3 loaded libjack at runtime (#135740). MuseScore 4 only has a JACK driver with `MUSE_MODULE_AUDIO_JACK`, which defaults to `OFF` ([MuseDeclareOptions.cmake](https://github.com/musescore/MuseScore/blob/v4.7.5/src/framework/cmake/MuseDeclareOptions.cmake#L21)) and is set neither here nor by upstream's Linux builds. When enabled, libjack is linked at build time ([driver/CMakeLists.txt](https://github.com/musescore/MuseScore/blob/v4.7.5/src/framework/audio/driver/CMakeLists.txt#L74-L83)), and nothing in `src/` loads it at runtime, so neither the library path nor the build input is used.

The current binary contains no reference to libjack (`strings …/libexec/mscore | grep -i jack` is empty).

Independent of #575336, which touches other lines of the same file.

Reviewed against nixpkgs-unstable, because musescore on master currently fails to build with Qt 6.12: https://hydra.nixos.org/build/349492077

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Prepared with Claude Code (Claude Opus 5.5): it wrote the change, commit message and this description, and checked the upstream build files cited above. I have reviewed the change and tested it as ticked above.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575349
base-commit: 2398bd0b2acbf8dccad019c837a4128b6526656f
