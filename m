From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] iptables{,-legacy}: migrate to by-name
Date: Tue, 21 Apr 2026 16:03:56 +0000
Message-ID: <512129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512129
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `iptables` and introduces a dedicated `iptables-legacy` package with clearer handling of the `nftablesCompat` option. The changes improve maintainability by relocating and simplifying package definitions.

**Refactoring and package relocation:**

* Moved the `iptables` package definition from `pkgs/os-specific/linux/iptables/default.nix` to `pkgs/by-name/ip/iptables/package.nix`, updating the file to use a more standard derivation style and modernizing the `src` attribute to use the `hash` field.

**Introduction of `iptables-legacy` and package override improvements:**

* Added a new `pkgs/by-name/ip/iptables-legacy/package.nix` that creates an `iptables-legacy` package by overriding the standard `iptables` package with `nftablesCompat = false`, and ensures no redundant arguments are passed.

**Cleanup and simplification in package set:**

* Removed the old references to `iptables` and `iptables-legacy` from `pkgs/top-level/all-packages.nix`, reflecting the new package locations and definitions.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/512129
base-commit: fb3ab0ee64cd9b813095e60808b49f344a7791c7
