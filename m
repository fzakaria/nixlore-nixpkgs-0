From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] teamviewer: migrate to by-name, use finalAttrs
Date: Tue, 31 Mar 2026 21:59:46 +0000
Message-ID: <505476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505476
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of TeamViewer in Nixpkgs by moving its package definition to the by-name directory and updating its build inputs and usage of Qt wrapping hooks. The changes also update how the TeamViewer version is referenced in the source URLs, and remove the old package reference from the top-level package list.

**TeamViewer package refactor and improvements:**

* Moved the TeamViewer package definition from `pkgs/applications/networking/remote/teamviewer/default.nix` to `pkgs/by-name/te/teamviewer/package.nix`, aligning with the by-name directory convention.
* Updated the use of the Qt wrapping hook from `wrapQtAppsHook` to `libsForQt5.wrapQtAppsHook` in both the function arguments and `nativeBuildInputs`, ensuring compatibility with the current Nixpkgs Qt packaging practices.

* Changed references from `version` to `finalAttrs.version` for constructing the TeamViewer download URLs, improving attribute access in the derivation.
* Switched from using `rec` to the `(finalAttrs: { ... })` function style for the derivation, modernizing the package definition.

**Top-level package cleanup:**

* Removed the direct reference to TeamViewer from `pkgs/top-level/all-packages.nix`, as it is now handled via the by-name directory.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/505476
base-commit: eed8cfc4f5cb677cddbe84aae8e915635d495c85
