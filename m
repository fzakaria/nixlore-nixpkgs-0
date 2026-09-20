From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kata-runtime: make the package updateable by nixpkgs-update
Date: Sun, 20 Sep 2026 16:09:24 +0000
Message-ID: <565277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565277
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`nixpkgs-update` cannot bump kata-runtime (see the [update logs](https://nixpkgs-update-logs.nix-community.org/kata-runtime/)). It updates `version`, the source hash and `vendorHash` in `package.nix`, but the per-architecture hashes for the kata images live in a sibling `kata-images.nix` that the rewriters never touch.

The `kata-images` fixed-output derivation is therefore instantiated with the new version and the old hash, fails, and `nix-build -A kata-runtime` fails at the dependency. That is why the log only reports `build log of 'kata-runtime' is not available`.

## Change

Add `passthru.updateScript` that:

1. runs `nix-update kata-runtime --version <latest>` for `package.nix` (version, source hash and `vendorHash`), then
2. refreshes the image hashes with `nix-update --subpackage kata-images --system {x86_64-linux,aarch64-linux} --version=skip`.

`kata-images` is exposed through `passthru`, so nix-update resolves its `meta.position` to `kata-images.nix` and rewrites the matching per-architecture hash in place.

## Verification

* `passthru.updateScript` is exposed and `kata-runtime` evaluates for `x86_64-linux`.
* Confirmed against nix-update that `--subpackage` resolves to `kata-images.nix` (`meta.position`) and updates its `outputHash`.
* `shellcheck` and `bash -n` clean.

## Disclaimer

This PR was authored by Deepseek V4.1 Flash following established update script conventions in nixpkgs, then subsequently tested by myself.

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/565277
base-commit: b2ebcc1fbe7f00e0ef384c7af99cdd49a88b95d4
