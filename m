From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Mon, 22 Jun 2026 18:36:15 +0000
Message-ID: <534339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces support for generating relative RPATHs (using `$ORIGIN`) for both **`auto-patchelf`** (via `autoPatchelfHook`) and **`patchelf`** (via its own setup hook during `stdenv`'s `fixupPhase`).

When enabled, absolute Nix store paths in the final RPATH are translated to relative paths starting with `$ORIGIN/`. Paths outside of the discovered Nix store (such as `/run/opengl-driver/lib` or other system paths) are preserved as absolute paths to prevent regressions.

### Proposed Changes

 1. **`auto-patchelf`**:
     - Added the `--relative-rpaths` flag to the `auto-patchelf` Python script.
     - Exposed it via the `autoPatchelfRelativeRpaths` environment variable in the `autoPatchelfHook` setup hook.
 2. **`patchelf` setup hook**:
    - Added the `patchelfRelativeRpaths` boolean option to `setup-hook.sh`. When `patchelfRelativeRpaths = true;` is set on a derivation, the `fixupPhase` automatically converts absolute Nix store RPATH entries to relative ones.

## Motivation
This is an important step towards enabling fully relocatable binaries in Nix.
- Blog post: https://fzakaria.com/2026/06/21/nix-needs-relocatable-binaries
- Kernel discussion: https://lore.kernel.org/linux-mm/20260622043934.179879-1-farid.m.zakaria@gmail.com/T/#m794063929f1d44cf95f1ddc76dd86dc2a36f9ffb

## Validation
Added an integration test `tests.auto-patchelf-hook-relative-rpaths`. Building the test package’s intermediate binary:
```
$ nix-build -A tests.auto-patchelf-hook-relative-rpaths.lib-check-autopatchelfed
$ patchelf --print-rpath result/bin/lib-check
    $ORIGIN/../../i41qls6r4h8liynp69s848rcv7m59zlq-foo-test/lib:$ORIGIN/../../rkbip9jaw6piq9lasd531xg1l37yr8zz-bar-test-dev/lib
```
```
$ nix-build -A tests.patchelf-relative-rpaths.lib-check
$ patchelf --print-rpath result/libexec/lib-check
    $ORIGIN/../../i41qls6r4h8liynp69s848rcv7m59zlq-foo-test/lib:$ORIGIN/../../rkbip9jaw6piq9lasd531xg1l37yr8zz-bar-test-
```
Assisted-by: Antigravity:Gemini-Pro

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534339
base-commit: 478605f6e9ca467d7fe67ce48d1cdd8201bc0b76
