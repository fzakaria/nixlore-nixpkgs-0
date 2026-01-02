From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3: add MinGW support for 3.13+
Date: Fri, 02 Jan 2026 16:33:33 +0000
Message-ID: <476281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476281
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add MinGW cross-compilation support for Python 3.13 and later versions.

## Changes

- Add curated MinGW patch series for CPython 3.13+ under `pkgs/development/interpreters/python/cpython/3.13/mingw/` (28 patches)
- Maintain existing Fedora MinGW patchset for Python 3.11 (`pythonOlder "3.12"`)
- Update `meta.broken` condition to allow Python 3.13+ on MinGW while keeping Python 3.12 marked as broken (unsupported gap)
- Improve Windows `postInstall` shebang cleanup robustness under `nullglob`

## Motivation

Python 3.13 is the default `python3` in nixpkgs as of late 2024/2025, but upstream nixpkgs only supports Python 3.11 on MinGW via Fedora patches. Python 3.12+ is currently marked as `broken` on Windows/MinGW. This unblocks many projects that depend on `meson` (i.e `glibc` with some additional incoming patches) 

This creates a significant evaluation blocker for the MinGW ecosystem: any package that depends on target `python3` fails to evaluate because Python 3.13 is broken on Windows. This affects packages that install Python scripts for Windows, use `python3` in `buildInputs`, or touch the target Python derivation during evaluation.

The new patchset enables the full MinGW cross-compilation ecosystem that depends on Python.

## Patch Provenance

The 28 patches in `cpython/3.13/mingw/` are ported and adapted from the [MSYS2 MINGW-packages](https://github.com/msys2/MINGW-packages) repository, which maintains production-ready MinGW builds of CPython.

## Validation

`nix eval .#pkgsCross.mingwW64.python313.meta.broken`  # Expected: false
`nix eval .#pkgsCross.mingwW64.python312.meta.broken`  # Expected: true

### Cross build (MinGW)
nix build .#pkgsCross.mingwW64.python313 --no-link -L --keep-failed

### Native build (regression check)
nix build .#python313 --no-link -L --keep-failed

## Things done

- Built on platform:
  - [x] x86_64-linux (cross to mingwW64)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476281
base-commit: 4eec252bad4c69e36b645657fafa711aeb60813d
