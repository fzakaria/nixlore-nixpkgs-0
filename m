From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libnoise: fix cross MinGW build and install layout
Date: Fri, 02 Jan 2026 19:04:39 +0000
Message-ID: <476336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476336
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix cross-compilation and install layout for libnoise.

## Changes

- Use build-machine CMake in cross builds
- Move shared libraries and MinGW import libraries (`*.dll.a`) from `$out/bin` to `$out/lib`
  so consumers can link reliably
- Allow Windows in `meta.platforms`

## Motivation

Upstream libnoise's CMake install rules place libraries in the wrong directory (bindir
instead of libdir), which breaks consumers trying to link against it. This is particularly
problematic on MinGW where import libraries (`*.dll.a`) need to be found via standard
library search paths.

This change ensures CMake runs on the build machine in cross builds and fixes the install
layout so consumers can use standard `-L` flags.

## Reference

MSYS2 PKGBUILD: https://github.com/msys2/MINGW-packages/tree/master/mingw-w64-libnoise

## Validation

```bash
# Cross build (MinGW)
nix build .#pkgsCross.mingwW64.libnoise --no-link -L

# Native build (regression check)
nix build .#libnoise --no-link -L
```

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
GitHub: https://github.com/NixOS/nixpkgs/pull/476336
base-commit: fb7944c166a3b630f177938e478f0378e64ce108
