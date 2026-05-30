From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] texmacs: migrate to by-name, refactor
Date: Sat, 30 May 2026 20:04:30 +0000
Message-ID: <526105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526105
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request migrates the `texmacs` package to the new package set layout under `pkgs/by-name/te/texmacs/package.nix`, modernizes its packaging, and updates its dependencies and build logic. It removes the old `default.nix` and `common.nix` files, consolidating and updating their logic into the new package file. The package is also removed from the legacy `all-packages.nix` listing, in line with the new package organization.

**Migration and Refactoring:**

* Moved the `texmacs` package definition from `pkgs/applications/editors/texmacs/default.nix` and `common.nix` to the new location `pkgs/by-name/te/texmacs/package.nix`, consolidating and modernizing the packaging logic. [[1]](diffhunk://#diff-6526bea1eb941f4b19d3c629315eeeaef686f61a1745fb63fa0d885d76f7ea3bL1-L81) [[2]](diffhunk://#diff-c67060248d13a44bee4149e9489b5e33cfe3067211f0f626898af0141b70f9e0L1-L124) [[3]](diffhunk://#diff-dd844eaafac9821f8356276e8a88cc201e782030d97d58500068df8ef0501ee6R1-R177)
* Removed the old `texmacs` entries from `all-packages.nix`, reflecting the migration to the new package set.

**Build and Dependency Improvements:**

* Updated the package to use `libsForQt5` for Qt dependencies and hooks, improving compatibility and maintainability.
* Refactored font resource handling and build flags for better clarity and control, with options for extra, Chinese, Japanese, and Korean fonts.
* Ensured all metadata, maintainers, and platform information are preserved and up to date in the new package definition.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/526105
base-commit: 0a58c228c623d9402c78ff1d9006db290aa1759e
