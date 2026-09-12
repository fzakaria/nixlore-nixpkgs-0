From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixVersions.nix_2_31: fix Cachix build hang on Darwin
Date: Sat, 12 Sep 2026 15:00:01 +0000
Message-ID: <562617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562617
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cachix hangs on aarch64-darwin while GHC loads its dependencies for Template Haskell. Its `DYLD_INSERT_LIBRARIES` workaround preloads Nix 2.31.5, whose library initialization probes Rosetta by running `arch` through `PATH`. With GNU `arch` now available after #555317, each child can preload the same library and recursively start another probe.

Backport https://github.com/NixOS/nix/pull/16067 to check for the Rosetta runtime file instead. The patch is applied only on Darwin. It is vendored because the upstream patch's include context needs adjustment for Nix 2.31; the functional change is unchanged.

Fixes #562481.

Validation:

- Full `cachix` build on aarch64-darwin with GHC 9.10.3: 116 examples, 0 failures, with the preload workaround and tests enabled.
- Nix's bundled functional suite: 169 passed, 32 skipped, 0 failed. This initial dependency build used the builder's default, unsandboxed configuration.
- GNU coreutils `arch` returned `arm64` with GNU `arch` first on `PATH` and the patched Nix libraries preloaded.
- The installed executable reports `cachix 1.12.1`.
- Nix evaluation confirmed unchanged Linux derivations for Nix 2.31 and `hercules-ci-cnix-store`; `nixfmt --check` passed.
- Fresh sandboxed Cachix build (`sandbox = true`): 116 examples, 0 failures; the installed executable runs. An unused derivation attribute forced fresh output paths to avoid Nix's [signed Mach-O limitation in `--check`](https://github.com/NixOS/nix/issues/6065).

Draft pending final human review. Codex (GPT-6) assisted with the backport, commit and PR text, and verification using `nix-build`, `nix-instantiate`, GNU `patch`, and `nixfmt`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/562617
base-commit: 440792c3a25ce5f11f2f13319df5258b7562bd33
