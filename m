From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libyuv: enable Windows builds and disable tests on MinGW
Date: Fri, 02 Jan 2026 19:06:33 +0000
Message-ID: <476339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476339
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable MinGW cross-compilation for libyuv.

## Changes

- Use build-machine CMake in cross builds
- Gate tests/checks to native builds only (disable for cross/MinGW)
- Allow Windows in `meta.platforms`

## Motivation

libyuv's unit test binary is enormous and can fail to assemble on MinGW with errors like
"too many sections" or "file too big". Tests also cannot run in cross builds.

The library itself builds and works correctly on MinGW; this change ensures tests are
only built and run when they can actually execute (native builds).

## Reference

MSYS2 PKGBUILD: https://github.com/msys2/MINGW-packages/tree/master/mingw-w64-libyuv

## Validation

### Cross build (MinGW)
`nix build .#pkgsCross.mingwW64.libyuv --no-link -L`

### Native build (regression check)
`nix build .#libyuv --no-link -L`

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476339
base-commit: fb7944c166a3b630f177938e478f0378e64ce108
