From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glib: add MinGW cross-compilation support
Date: Fri, 02 Jan 2026 17:58:10 +0000
Message-ID: <476314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476314
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add MinGW cross-compilation support for GLib.

## Changes

- Disable sysprof for Windows/MinGW targets (`-Dsysprof=disabled`)
  - `libsysprof-capture` uses Unix-only headers (`sys/mman.h`, `sys/syscall.h`, `endian.h`)
  - Not available on Windows/MinGW
- Use `buildPackages.python3Packages.*` for nested Python package sets
  - Avoids accidentally evaluating target Python packages in cross builds
  - Ensures build-time Python tooling is used for code generation
- Gate `bash`/`gnum4` dependencies to Unix targets only
  - Prevents evaluation failures when cross-compiling to Windows

## Motivation

GLib builds successfully on Linux/macOS but fails when cross-compiling to MinGW (`pkgsCross.mingwW64`) due to:

1. **sysprof evaluation failure**: `libsysprof-capture` attempts to use POSIX-specific headers that don't exist on Windows
2. **Python package set evaluation**: Nested `python3Packages.*` references can resolve to the target (Windows) Python package set, which may be unavailable or broken in cross contexts
3. **Unix tool dependencies**: `bash` and `gnum4` are runtime dependencies on Unix but meaningless (and potentially broken) on Windows targets

This pattern is consistent with MSYS2's `mingw-w64-glib2` packaging, which explicitly disables sysprof for MinGW builds.

## Reference

- MSYS2 PKGBUILD: [mingw-w64-glib2](https://github.com/msys2/MINGW-packages/blob/master/mingw-w64-glib2/PKGBUILD) disables sysprof

## Validation

### Cross build (MinGW)
`nix build .#pkgsCross.mingwW64.glib --no-link -L`

### Native build (regression check)
`nix build .#glib --no-link -L`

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unst

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476314
base-commit: 5e931b16fa2c996f2cbe227f525568264d52a471
