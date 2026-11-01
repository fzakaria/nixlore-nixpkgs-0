From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trios: init at 1.7.0
Date: Sun, 01 Nov 2026 20:40:39 +0000
Message-ID: <581925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `trios` 1.7.0, a Linux Flutter mod manager for Starsector, and lists me (`twstagg`) as a maintainer.

The package builds upstream tag `1.7.0` with `flutter347.buildFlutterApplication`. pub2nix needs the dependency graph at evaluation time, so the package carries upstream's `pubspec.lock` rendered as `pubspec.lock.json` plus SRI hashes for its three git dependencies. Both files come from the package's update helpers.

`flutter build linux` calls CMake directly, so the cmake builder's setup hook never sets the search paths; `preBuild` provides `CMAKE_INCLUDE_PATH` and `CMAKE_LIBRARY_PATH` for the native dependencies. pub2nix also supplies `.dart_tool/package_config.json`, so the exact Flutter SDK pin in upstream's `pubspec.yaml` doesn't trigger dependency resolution during the build. I didn't need the Clang warning suppression upstream uses for older compilers.

Homepage: <https://github.com/wispborne/TriOS>
Changelog: <https://github.com/wispborne/TriOS/releases/tag/1.7.0>

## Testing
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A trios -o result-trios
...
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#trios
...
```
Built and launched under Xvfb on `x86_64-linux` with XDG data, config and state directories pointed at a scratch location. `nixpkgs-vet` validates, `nixfmt --check` is clean, `desktop-file-validate` exits 0.

No vendored 7-Zip binaries are left in `$out`. The wrapper provides `7zz`, `xdg-utils`, `gio`, `ps`, `update-desktop-database` and `java`, and `TRIOS_7ZZ` points straight at the packaged `7zz`. With the read-only Starsector store path selected, TriOS scans mods under `$XDG_DATA_HOME/starsector/mods` without permission errors, and selecting a different, writable game directory keeps upstream's `<gameDir>/mods`. The game-version fallback reads `starsector.log` from the redirected XDG location when the obfuscation jar isn't there. The committed lock and hash files reproduce byte-for-byte from the generators.

## Notes for reviewers

Upstream bundles 7-Zip binaries. The first patch makes TriOS prefer a system `7zz` or `7zzs` over its bundled copy, and the package deletes the bundled Linux binaries and puts nixpkgs' `7zz` on `PATH`. The second patch redirects mods, saves and logs to Starsector's XDG locations only when the selected game directory resolves to `STARSECTOR_DIR`, so a second writable installation stays on upstream's normal paths. Both changes are also proposed upstream in [wispborne/TriOS#271](https://github.com/wispborne/TriOS/pull/271), and the patches can come out here if that merges.

The TriOS Community License v1.0 applies Apache-2.0 to TriOS source, binaries and documentation with extra restrictions on "Extensive Use". I marked it `free = false` and `redistributable = true`: those terms aren't DFSG-free, but packaging the software isn't Extensive Use. Starsector is unfree and isn't a dependency of the default package. If you have it, opt in with `trios.override { starsectorPath = "${pkgs.starsector}/share/starsector"; }`. The argument is named `starsectorPath` so `callPackage` doesn't put the game into every TriOS closure.

Crash reporting is off upstream by default. `allowCrashReporting` starts `false` and Sentry only initialises if the user turns it on.

`meta.sourceProvenance` includes `binaryBytecode` for `JpsAtHome.jar` and `TriOS-Companion-Mod.jar`, which upstream ships prebuilt. The companion mod's source is in the repository, but rebuilding it needs the Starsector API jars and `lw_Console.jar` from Console Commands. JpsAtHome's source isn't in the release.

The JDK is a runtime dependency: `libdartjni.so` needs `libjvm.so` and has a RUNPATH into the JDK, and TriOS's process detector uses the `java` executable. `openjdk_headless` would only save about 4 MiB over `openjdk`.

The Dart hook sets `__structuredAttrs` and `strictDeps`. Under structured attributes the Dart hook's `pubspecLockFilePath` comes out empty, so the expression points it at the committed lock file. The desktop entry comes from `makeDesktopItem`; its `Categories=Game` has no trailing semicolon and it adds `Version=1.5`, both of which `desktop-file-validate` accepts.

`passthru.updateScript` bumps the source version and regenerates both dependency files. Its three-component version regex picks release tags and excludes `-previewN`. `platforms = lib.platforms.linux`, since upstream builds a Linux target.

## AI disclosure

My LLM and I wrote the packaging based on upstream's Flutter build, and a second pass verified it on Qwen3.8-Flash-Yamz. Afterwards, I proof-read it, and I ran the checks above.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581925`
Commit: `4d4b4f706354498051e832698e119ce0c0935984`

---
### `x86_64-linux`

  ✅ 1 package built:

- trios

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581925
base-commit: 2a170b512fd8be94027fa92647f78d85cb983c93
