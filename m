From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jellyfin-desktop: migrate to by-name and switch to kdePackages Qt stack
Date: Tue, 13 Jan 2026 00:54:17 +0000
Message-ID: <479538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479538
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and updates the packaging for `jellyfin-desktop` in Nixpkgs. The package definition is moved to a new location under the by-name directory, and its dependencies are updated to use the `kdePackages` set for Qt and related libraries. No changes are made to the application's functionality, but the build is now more consistent with other KDE/Qt applications in the repository.

Key changes:

**Package relocation and reference update:**
* Moved the `jellyfin-desktop` package definition from `pkgs/applications/video/jellyfin-desktop/default.nix` to `pkgs/by-name/je/jellyfin-desktop/package.nix`, reflecting the new by-name directory structure.
* Removed the old reference to `jellyfin-desktop` from `all-packages.nix`, as it will now be picked up automatically from the new location.

**Dependency and build improvements:**
* Updated all Qt and related dependencies to use the `kdePackages` set (e.g., `kdePackages.qtbase`, `kdePackages.qtdeclarative`, etc.), including `mpvqt` and `wrapQtAppsHook`, ensuring consistency and compatibility with other KDE/Qt packages.

* Updated the derivation to use the `stdenv.mkDerivation (finalAttrs: { ... })` style instead of the legacy `rec` form, improving maintainability and aligning with modern Nixpkgs practices.
* Changed the `src` attribute to use the `tag` field instead of `rev` for fetching the source from GitHub, clarifying intent and aligning with common conventions.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479538
base-commit: dfe65c152beb28a861161517d808a4483fcd2eef
