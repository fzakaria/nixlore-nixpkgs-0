From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] coolreader: migrate to by-name, modernize derivation
Date: Fri, 03 Apr 2026 13:44:20 +0000
Message-ID: <506308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506308
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and updates the packaging for the `coolreader` application to use the standardized `by-name` directory structure and modernizes its dependencies on Qt5 libraries. The changes also remove the old package reference from the top-level package list.

**Migration and Dependency Updates:**

* Renamed and moved the `coolreader` package definition from `pkgs/applications/misc/coolreader/default.nix` to `pkgs/by-name/co/coolreader/package.nix`, aligning with the new `by-name` directory structure.
* Updated dependencies to use `libsForQt5` for `wrapQtAppsHook` and `qttools`, ensuring compatibility with the Nixpkgs Qt5 packaging conventions.

* Changed the GitHub source fetching to use `tag` and `hash` instead of `rev` and `sha256` for clarity and consistency with modern Nixpkgs practices.

**Top-level Package List:**

* Removed the old `coolreader` package reference from `pkgs/top-level/all-packages.nix`, as it is now handled via the new location and conventions.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/506308
base-commit: 5c6966bdd57fe30e8d7c9db0290543700969bcff
