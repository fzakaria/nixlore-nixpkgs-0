From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gperftools: avoid pthread benchmarks on MinGW
Date: Fri, 02 Jan 2026 16:14:11 +0000
Message-ID: <476270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476270
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix MinGW cross-compilation by disabling benchmark programs that require pthreads.

## Changes

The benchmark sources (`benchmark/binary_trees.cc` and others) unconditionally include `<pthread.h>`, which is not available on MinGW in a usable form for the benchmark harness.

This PR:
- Adds `./mingw-disable-benchmarks.patch` to skip building benchmark programs on MinGW
- The core gperftools library remains fully buildable and functional

The patch wraps the benchmark build rules in `Makefile.am` with `if !MINGW ... endif` conditionals.

## Reference

MSYS2 PKGBUILD: [mingw-w64-gperftools](https://github.com/msys2/MINGW-packages/tree/master/mingw-w64-gperftools)

## Validation

### Cross build (MinGW)
`nix build .#pkgsCross.mingwW64.gperftools --no-link -L`

### Native build (regression check)
`nix build .#gperftools --no-link -L`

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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476270
base-commit: dd3662ec56b7f6456fbd36e76aefee4d7ccabf12
