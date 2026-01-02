From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nghttp3, ngtcp2: add MinGW/Windows cross-compilation support
Date: Fri, 02 Jan 2026 18:09:39 +0000
Message-ID: <476318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476318
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add MinGW cross-compilation support for nghttp3 and ngtcp2, enabling curl's HTTP/3 and QUIC support on Windows. This allows curl to cross compile under MinGW.

## Changes

### nghttp3
- Add `ENABLE_LIB_ONLY=ON` for MinGW builds
  - Skips example programs that use Unix-only headers (`<arpa/inet.h>`)
- Disable tests on MinGW (cross builds can't run target executables)
- Expand `meta.platforms` to include Windows

### ngtcp2
- Exclude `libev` on MinGW
  - Only needed for example programs, not the library itself
- Add MinGW to the `ENABLE_LIB_ONLY` condition
  - Avoids building examples that depend on Linux-specific APIs
- Disable tests on MinGW (cross builds can't run target executables)
- Expand `meta.platforms` to include Windows

## Motivation

These libraries are **required dependencies for curl's HTTP/3 support**. Without MinGW support in nghttp3/ngtcp2, `pkgsCross.mingwW64.curl` cannot be built with HTTP/3 capabilities.

The example programs in both libraries unconditionally include Unix/Linux-specific headers and APIs:
- nghttp3 examples use `<arpa/inet.h>` (BSD sockets API)
- ngtcp2 examples use Linux-specific APIs and depend on `libev`

However, the **libraries themselves are portable** and build successfully on MinGW when only the library components are built (`ENABLE_LIB_ONLY=ON`).

## Reference

- MSYS2 packaging:
  - [mingw-w64-nghttp3](https://github.com/msys2/MINGW-packages/blob/master/mingw-w64-nghttp3/PKGBUILD) uses `ENABLE_LIB_ONLY=ON`
  - [mingw-w64-ngtcp2](https://github.com/msys2/MINGW-packages/blob/master/mingw-w64-ngtcp2/PKGBUILD) uses `ENABLE_LIB_ONLY=ON`

## Validation

### Cross builds (MinGW)
`nix build .#pkgsCross.mingwW64.nghttp3 --no-link -L`
`nix build .#pkgsCross.mingwW64.ngtcp2 --no-link -L`
`nix build .#pkgsCross.mingwW64.curl --no-link -L`

### Native builds (regression check)
`nix build .#nghttp3 --no-link -L`
`nix build .#ngtcp2 --no-link -L`
`nix build .#curl --no-link -L`

All builds succeed.

## Things done

- Built on platform:
  - [x] x86_64-linux (cross to mingwW64)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests` (curl tests pass).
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
GitHub: https://github.com/NixOS/nixpkgs/pull/476318
base-commit: 5e931b16fa2c996f2cbe227f525568264d52a471
