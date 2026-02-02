From: "shaogme" <shaogme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kmod: 31 -> 34
Date: Mon, 02 Feb 2026 12:00:37 +0000
Message-ID: <486252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486252
X-GitHub-Login: shaogme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

This pull request updates `kmod` from version 31 to 34.

The primary motivation is to resolve build failures encountered when building NixOS images (specifically `makeModulesClosure`) with **Linux Kernel 6.12+**.

Starting with Linux 6.12, the generated `modules.builtin` and `modules.builtin.modinfo` files contain absolute paths from the build environment. The older version of `depmod` (kmod v31) fails to handle these correctly within the Nix build sandbox, resulting in errors like:
```
error: path '/nix/store/...-linux-6.12.68-modules-shrunk/lib' is not in the Nix store
```
Updating to `kmod` v34 fixes this issue as it correctly handles the new module path formats.

## Changes

- **Update Version**: v31 -> v34
- **Remove Patches**:
  - Dropped `module-dir.patch`. The upstream code has been refactored significantly (e.g., introduction of `kmod_get_dirname`), making the old patch incompatible but functionality is preserved.
  - Dropped `musl.patch`: Included in upstream release.
- **Refreshed Patches**:
  - Refreshed `enable-static.patch` for v34 to continue supporting static builds.
- **Fix Symlinks**: Removed manual creation of `sbin` symlinks in `postInstall` which were causing "reflexive symlink" errors during the fixup phase.
- **Build Configuration**: Added `--disable-manpages`. Version 34 requires `scdoc` to build manual pages, which would introduce a new build dependency. Disabling them for now to keep the closure minimal and fix the build.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/486252
base-commit: 7dd5f05b679962c378afdea905a4157958fbcfbf
