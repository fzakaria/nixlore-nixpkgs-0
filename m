From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lp_solve: migrate to by-name, refactor
Date: Mon, 23 Mar 2026 15:33:08 +0000
Message-ID: <502682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502682
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and modernizes the packaging of `lp_solve` in the Nixpkgs repository. The package definition has been moved to the new by-name directory structure, updated to use more idiomatic and maintainable patterns, and its inclusion in the top-level package list has been temporarily removed.

Key changes include:

**Package location and structure modernization:**
* Moved the `lp_solve` package from `pkgs/applications/science/math/lp_solve/default.nix` to `pkgs/by-name/lp/lp_solve/package.nix`, aligning with the by-name directory convention.
* Updated the derivation to use the `finalAttrs` argument style and replaced deprecated `rec` with a lambda for better maintainability.

**Dependency and platform handling improvements:**
* Refactored Darwin (macOS) dependency handling to use the `darwin` package set, improving clarity and correctness for platform-specific dependencies.

**Top-level package list update:**
* Removed the `lp_solve` entry from `pkgs/top-level/all-packages.nix`, likely as part of the migration to the new by-name structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/502682
base-commit: 599d9b8a411c047a76ddbc622de2d6a80a66c294
