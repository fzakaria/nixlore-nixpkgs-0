From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libwebp: disable CLI tools on MinGW
Date: Fri, 02 Jan 2026 19:14:27 +0000
Message-ID: <476343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476343
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix MinGW cross-compilation for libwebp by disabling fragile CLI tools.

## Dependencies
- #476269 

## Changes

- Disable CLI tool builds on MinGW (`-DWEBP_BUILD_ANIM_UTILS=OFF`, `-DWEBP_BUILD_CWEBP=OFF`, etc.)
- Consumers like `gdk-pixbuf` only need the libraries, not the CLI tools

## Motivation

When cross-compiling libwebp to MinGW, linking CLI tools (notably `img2webp.exe`) fails with
unresolved references to `WebPAnim*` and `WebPMux*` symbols. MSYS2 takes the same approach
of building library-only for MinGW.

The libraries themselves build and link correctly; this change only affects the optional
CLI utilities.

It depends on: `mingw-libjpeg-turbo`

## Reference

MSYS2 PKGBUILD: https://github.com/msys2/MINGW-packages/tree/master/mingw-w64-libwebp

## Validation

### Cross build (MinGW)
`nix build .#pkgsCross.mingwW64.libwebp --no-link -L`

### Native build (regression check)
`nix build .#libwebp --no-link -L`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/476343
base-commit: fb7944c166a3b630f177938e478f0378e64ce108
