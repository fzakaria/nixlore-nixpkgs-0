From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luajit: enable MinGW build
Date: Fri, 02 Jan 2026 19:08:49 +0000
Message-ID: <476342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476342
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable cross-compilation to MinGW/Windows for LuaJIT.

## Changes

- Set `TARGET_SYS=Windows` when cross-compiling to MinGW to avoid ELF-specific assembly directives
- Add `.exe` install compatibility workaround (copy `src/luajit.exe` to `src/luajit` in `preInstall`)
- Allow Windows in `meta.platforms`

## Motivation

LuaJIT's build system needs an explicit Windows target when cross-compiling to MinGW.
Without `TARGET_SYS=Windows`, the build emits ELF-specific assembler directives
(`.hidden`, `.type`, `.size`) in `buildvm_x86.dasc`, which fail with the PE/COFF toolchain.

Additionally, the upstream install rule expects `src/luajit` but MinGW produces `src/luajit.exe`,
causing install failures.

## Reference

MSYS2 PKGBUILD: https://github.com/msys2/MINGW-packages/tree/master/mingw-w64-luajit

## Validation

### Cross build (MinGW)
`nix build .#pkgsCross.mingwW64.luajit --no-link -L`

### Native build (regression check)
`nix build .#luajit --no-link -L`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/476342
base-commit: d9dd5de9b4a8ea1fbbe1ea496a8d74b4e4919750
