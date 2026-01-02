From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdk-pixbuf: fix MinGW cross build
Date: Fri, 02 Jan 2026 19:19:14 +0000
Message-ID: <476344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476344
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable MinGW cross-compilation for gdk-pixbuf.

## Dependencies
- #476281
- #476314 
- #476343 

## Changes

- Create a bin-only wrapper for required GLib build tools (`glib-mkenums`, `glib-genmarshal`, `glib-compile-resources`)
  to avoid leaking build-machine GLib headers and `.pc` files into Meson's target dependency resolution
- Allow Windows in `meta.platforms`

## Motivation

gdk-pixbuf needs GLib utilities at build time (glib-mkenums, glib-genmarshal, glib-compile-resources, ...).

Adding build-machine `glib.dev` directly to `nativeBuildInputs` can leak native headers and
pkg-config files into Meson's target dependency resolution, causing bizarre type errors
(e.g., missing `uid_t`, pointer-size assertions firing) in MinGW cross builds.

This PR provides a small bin-only wrapper that exposes only the required GLib executables,
avoiding header/`.pc` leakage.

Depends on:
-  `mingw-python3-313` (gdk-pixbuf evaluation can be blocked if target Python is broken)
- Wave 3: `mingw-glib` (runtime dependency)
- Wave 4: `mingw-libwebp` (codec dependency; will fail evaluation without it)

## Reference

MSYS2 PKGBUILD: https://github.com/msys2/MINGW-packages/tree/master/mingw-w64-gdk-pixbuf2

## Validation

### Cross build (MinGW)
`nix build .#pkgsCross.mingwW64.gdk-pixbuf --no-link -L`

### Native build (regression check)
`nix build .#gdk-pixbuf --no-link -L`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/476344
base-commit: 40e4909fddd8594447965671caccb4ed720043a4
