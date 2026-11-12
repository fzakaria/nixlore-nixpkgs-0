From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] esphome: run in an FHS env on Linux
Date: Thu, 12 Nov 2026 20:05:13 +0000
Message-ID: <587352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587352
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes ESPHome compile firmware again on NixOS with the prebuilt toolchains it now downloads. On Linux the `esphome` CLI now runs in a `buildFHSEnv`, as `arduino-cli` does for the same problem. The Device Builder runs that CLI for its compiles. The NixOS module is unchanged.

This replaces this PR's earlier approach, which scoped nix-ld to the `esphome` unit with new module options. As a package maintainer pointed out in #586902, that was a broad change in the wrong place. The fix belongs in the package, and it now works the same from a shell as from the service.

## Why

ESPHome no longer goes through PlatformIO, and its nixpkgs `buildFHSEnv` wrapper, for its two main targets. ESP-IDF became the default ESP32 framework in 2026.7 (esphome/esphome#16910), and ESPHome's own Arduino toolchain became the default for ESP8266 in 2026.10 (esphome/esphome#19886). Both download gcc, cmake and other tools built for generic Linux into the state directory. Their interpreter is `/lib64/ld-linux-x86-64.so.2`, so every compile fails with stub-ld's "Could not start dynamically linked executable".

## What changes

- `esphome`: on Linux, the CLI is a `buildFHSEnv` whose `runScript` is the Python application, which stays available as `esphome.unwrapped`. This follows `pkgs/by-name/ar/arduino-cli/package.nix`, which wraps `arduino-cli` the same way because its downloaded toolchains have the same interpreter path.
  - Besides the FHS base packages (glibc, libstdc++, bash and coreutils among them), `targetPkgs` adds `zlib` and `zstd` for the toolchains, and `ncurses`, `libusb1` and `udev` for the ESP-IDF debugging and flashing tools.
  - Shell completions are linked in from the unwrapped package. `src` and `tests` are passed through.
  - The FHS env's `/usr/bin` holds `sh`, so ESP-IDF's ninja finds it on `PATH` (#586902). #592099 fixes that in the wrapper too, and the two merge without conflicts.
  - The wrapping goes through a small `buildEsphome` helper, so the Python application's attribute set keeps its indentation and the diff stays small.
  - Darwin is unchanged.
- `esphome-device-builder` imports `esphome` as a Python module, so it now uses `esphome.unwrapped`, and it runs the FHS CLI for compiles through its sibling-CLI substitution. Its dependency list named the `esphome` function argument, which `with pythonPackages;` does not shadow, so it now names `pythonPackages.esphome`.
- `nixosTests.esphome`: the TCP node gains a oneshot that copies the `esphome` unit's `serviceConfig` and environment, so it runs under the unit's seccomp filter, `MemoryDenyWriteExecute` and empty capability set. It runs the FHS `esphome version`. It also runs a zlib-linked ELF with a generic interpreter path and no RPATH, built offline, in an FHS env with esphome's `targetPkgs`. The test checks that `sh` resolves to `/usr/bin/sh` there and that the ELF fails with stub-ld's message outside the env.

The module's existing hardening already allows the namespaces and mounts that bubblewrap needs, because it was set up for PlatformIO's FHS env, so the unit needs no changes.

Overriding the Python application on Linux now goes through `esphome.unwrapped`, for example `esphome.unwrapped.overridePythonAttrs`. Nothing in nixpkgs overrides it.

## Related

- #592099 puts `sh` on the wrapper's `PATH` and fixes #586902. This PR doesn't need it, and the two are compatible.
- #461102 (my WIP) adds firmware compile tests for the module. Those need network access to download the toolchains, so this PR's test uses a stand-in binary instead.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin (evaluated only)
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Testing details:

- `nixosTests.esphome`, `esphome` and `esphome-device-builder`, including its test suite, build on x86_64-linux. In the test log, the Device Builder's startup check of the CLI also passes inside the unit ("ESPHome CLI sanity check OK").
- To check that the test catches a regression, I removed `zlib` from `targetPkgs`. The probe subtest then fails with "libz.so.1: cannot open shared object file".
- Real firmware compiles: with this change and the stock module, with no nix-ld and nothing added to the unit's `path`, the Device Builder compiled ESP8266 (`esp01_1m`), ESP32 Arduino and ESP32 ESP-IDF (`esp32dev`) configs in a NixOS VM with internet access. Each produced a flashable `firmware.bin` and `firmware.factory.bin`, plus a bootloader for ESP32. This is the network-enabled VM test from my own configuration, which the nixpkgs sandbox can't run.
- The FHS env adds about 3 MB to the `esphome` closure, which is about 1.2 GB.
- `esphome` and `esphome-device-builder` evaluate on aarch64-darwin.
- `nixfmt --check` passes on the changed files.

### AI assistance

Claude Code (Claude Opus 5.5) wrote this change, the test and this description, and ran the tests listed above. The commit carries an `Assisted-by:` trailer. I reviewed the diff and the test logs before submitting.


[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587352
base-commit: 8c1f751ae3ddd27d79147148e41babc70d578f1c
