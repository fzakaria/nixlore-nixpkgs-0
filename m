From: "felixzieger" <felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haven: fix TOML parse error in .env.example
Date: Fri, 27 Feb 2026 11:32:44 +0000
Message-ID: <494695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494695
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

The upstream `.env.example` shipped with v1.2.0 contains `WOT_REFRESH_INTERVAL=24h` which is not valid TOML (unquoted string). This causes `builtins.fromTOML` to fail in the NixOS module, breaking builds for anyone enabling `services.haven`.

This PR pins to upstream commit [1f81770](https://github.com/barrydeen/haven/commit/1f81770d3a79f8ebb2f037b37635ab66e02d13d8) which quotes the value as `"24h"`. Also updates the GitHub owner from `bitvora` to `barrydeen` following the upstream repository transfer.

Resolves #494493

## Things done

- [x] Built on platform(s)
  - [x] x86_64-darwin
- [ ] Tested, as applicable:
  - [ ] NixOS test(s) (look at [nixos/tests/](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - [ ] and target platforms (determine via `meta.platforms`)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - [x] `nix-build -A haven` succeeds
- For package updates:
  - [x] Checked that the update matches the [package update guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#how-to-update-a-package)
  - [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494695
base-commit: a7fb2f1a3b90c99282bcdb813df9fb67d6697726
