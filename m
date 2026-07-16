From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] piped: 0-unstable-2024-11-04 -> 0-unstable-2026-07-06
Date: Thu, 16 Jul 2026 15:22:46 +0000
Message-ID: <542621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542621
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Switch `piped` `updateScript` from `unstableGitUpdater` to `nix-update-script` so automated updates also refresh `pnpmDeps.hash` (source-only updates left the pnpm store stale and failed with `ERR_PNPM_NO_OFFLINE_TARBALL`).
- Bump to `0-unstable-2026-07-06` (`335b10d`), including the new `pnpmDeps` hash.

Fixes the failure seen in the nixpkgs-update bot log: https://nixpkgs-update-logs.nix-community.org/piped/2026-07-16.log

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality
- [ ] Ran `nixpkgs-review` on this PR
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module
  - [ ] Module update: when the change is significant
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)

### Automation/AI disclosure

This change was produced with assistance from Grok (xAI). Commits include `Assisted-by: Grok (xAI)` trailers. Source/version and `pnpmDeps` hashes were obtained via `nix-update` / the package update script; the result has been reviewed for intent and packaging correctness. Draft PR until build verification is completed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542621
base-commit: 71e7150890dfcdaf82c222327ec8e8c2acd8206a
