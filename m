From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.mlx: 0.31.2 -> 0.32.0
Date: Sat, 18 Jul 2026 15:57:24 +0000
Message-ID: <543261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543261
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `python3Packages.mlx` to 0.32.0.

MLX 0.32.0 expects nanobind 2.13.0, now available on `master` after #541843. Its CMake `FetchContent` block changed enough that the existing `dont-fetch-nanobind.patch` no longer applies. Instead of carrying another fragile textual patch, this points CMake at nixpkgs' nanobind source with `FETCHCONTENT_SOURCE_DIR_NANOBIND`.

The old Darwin patch is removed as well; the derivation already sets `MLX_BUILD_METAL=false`, so that patched Metal path is not used by this source build.

Changelog: https://github.com/ml-explore/mlx/releases/tag/v0.32.0

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Additional checks run:

- [x] `git diff --check`
- [x] `nix eval --impure --raw --expr 'let pkgs = import ./. {}; in pkgs.python3Packages.mlx.version'` -> `0.32.0`
- [x] `nix eval --impure --raw --expr 'let pkgs = import ./. {}; in pkgs.python3Packages.nanobind.version'` -> `2.13.0`
- [x] `nix build --impure --no-link .#legacyPackages.x86_64-linux.python3Packages.mlx --dry-run`

A local `aarch64-darwin` MLX source build got past patching/configure/compile and then failed during wheel install with `ffi_trampoline_table_alloc_block_invoke`, which appears to be the broader Darwin/libffi issue tracked in #541367 rather than the update-bot patch failure addressed here.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/543261
base-commit: 781b33addf8458a563730449bc3810758f6df6f9
