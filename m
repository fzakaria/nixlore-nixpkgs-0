From: "coffeeispower" <coffeeispower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flutter: preserve $ORIGIN in Linux engine RUNPATH
Date: Thu, 15 Oct 2026 14:15:57 +0000
Message-ID: <574475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574475
X-GitHub-Login: coffeeispower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Flutter Linux engine artifact packaged by Nixpkgs loses `$ORIGIN` from its RUNPATH during ELF fixup. This breaks Flutter/Dart native assets bundled beside `libflutter_linux_gtk.so`, unless the application's library directory is added to `LD_LIBRARY_PATH`.

## Problem

`libflutter_linux_gtk.so` from the Nixpkgs Flutter SDK had absolute Nix store dependency paths in its RUNPATH but no `$ORIGIN`. A bundled native asset such as shared libraries therefore could not be found from the application's `bundle/lib` directory without `LD_LIBRARY_PATH`.

The upstream Flutter Linux engine artifact already contains `$ORIGIN`, so this is introduced by Nixpkgs packaging rather than by the Flutter application.

## Evidence

- The raw upstream Flutter artifact has `RUNPATH [$ORIGIN]`.
- Before this change, the prepared Nixpkgs artifact had only `/nix/store/.../lib` entries.
- Adding `$ORIGIN` to the packaged engine RUNPATH allows the bundled native library to load without `LD_LIBRARY_PATH`.

## Fix

`pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix` runs `autoPatchelfHook`. Its default RPATH shrinking removed `$ORIGIN` while retaining the discovered Nix store paths.

Set `autoPatchelfFlags = [ "--preserve-origin" ]` for this artifact preparation derivation. This preserves `$ORIGIN` alongside the existing Nix store dependency paths and does not disable ELF fixups globally.

This PR was prepared with Codex assistance; the contributor reviewed the patch, derivation flow, and validation results before submission.

## Testing

- Built the Linux Flutter artifact derivation on x86_64-linux:
  `nix build --impure --no-link --print-out-paths --expr 'let p = import ./default.nix {}; in p.flutterPackages-bin.v3_47.cacheDir.passthru.flutterPlatform.linux'`
- Inspected `libflutter_linux_gtk.so` with `readelf -d` and `patchelf --print-rpath`.
- Verified all Linux engine variants (`linux-x64`, `linux-x64-profile`, and `linux-x64-release`) contain `$ORIGIN` and retain `/nix/store/.../lib` entries.
- Ran `nix build --impure --no-link .#tests.auto-patchelf-hook-preserve-origin` successfully.
- A full `.#flutterPackages-bin.v3_47` build was not completed because it began downloading approximately 1.2 GiB of unrelated platform artifacts.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574475
base-commit: bd2146bf63de0af58a6e4e1afd03c0e3488d4a20
