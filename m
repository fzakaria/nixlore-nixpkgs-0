From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libdatrie: fix MinGW .exe symlink handling
Date: Fri, 02 Jan 2026 16:17:00 +0000
Message-ID: <476271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476271
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add MinGW/Windows cross-compilation support and fix executable symlink handling.

## Changes

On MinGW, executables are built with a `.exe` suffix, but upstream install rules create symlinks without it. This causes fixup to fail with `noBrokenSymlinks` errors.

This PR:
- Creates MinGW-compatible compatibility shims and symlinks in `postInstall`:
  - `trietool` → `trietool.exe` (shim for build tools expecting Unix-style names)
  - `trietool-0.2` → `trietool-0.2.exe` (versioned symlink)
- Expands `meta.platforms` to include Windows so `pkgsCross.mingwW64` can evaluate and build it

## Reference

MSYS2 PKGBUILD: [mingw-w64-libdatrie](https://github.com/msys2/MINGW-packages/tree/master/mingw-w64-libdatrie)

## Validation

### Cross build (MinGW)
`nix build .#pkgsCross.mingwW64.libdatrie --no-link -L`

### Native build (regression check)
`nix build .#libdatrie --no-link -L`

### Verify symlink structure (MinGW)
```bash
out="$(nix path-info .#pkgsCross.mingwW64.libdatrie)"
ls -la "$out/bin" | grep -E 'trietool'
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
GitHub: https://github.com/NixOS/nixpkgs/pull/476271
base-commit: dd3662ec56b7f6456fbd36e76aefee4d7ccabf12
