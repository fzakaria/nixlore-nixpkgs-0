From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vessel: migrate to by-name, use multilib, modernize
Date: Tue, 17 Mar 2026 00:01:21 +0000
Message-ID: <500560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500560
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request migrates the `vessel` package from its previous location under `pkgs/games` to the new by-name directory structure at `pkgs/by-name/ve/vessel`. The packaging logic has been updated to use `pkgsi686Linux` dependencies throughout, improving cross-platform clarity and correctness. Some attributes and dependency handling have also been modernized for improved maintainability.

**Migration and Refactoring:**

* Moved the `vessel` package from `pkgs/games/vessel/default.nix` to `pkgs/by-name/ve/vessel/package.nix`, updating references and structure for consistency with the by-name convention.
* Updated the package to use `pkgsi686Linux` for all dependencies and the build environment, ensuring proper 32-bit compatibility and simplifying platform checks.
* Modernized the `src` attribute to use the `hash` field instead of the deprecated `sha256`, and improved error messaging for unsupported platforms.
* Updated the wrapper script to use `pkgsi686Linux.runtimeShell` for consistency with the new environment.

**Top-level Package Set Update:**

* Removed the legacy reference to `vessel` in `pkgs/top-level/all-packages.nix`, as the package is now managed via the by-name directory.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500560
base-commit: a02c1e1578e594c4d0071414716f294b5ee53f84
