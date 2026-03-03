From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bcompare: migrate to by-name, hardcode pname
Date: Tue, 03 Mar 2026 14:56:14 +0000
Message-ID: <496234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496234
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and updates the packaging for the `bcompare` (Beyond Compare) application in Nixpkgs. The package definition was moved to the `by-name` directory, and its dependencies and build instructions were updated to use the modern `libsForQt5` namespace for KDE libraries. Additionally, the download URL and some build script details were corrected for consistency and reliability.

**Package migration and dependency updates:**

* The `bcompare` package was moved from `pkgs/applications/version-management/bcompare/default.nix` to `pkgs/by-name/bc/bcompare/package.nix`, aligning with the by-name directory structure.
* KDE dependencies (`kio`, `kservice`, `ki18n`, `kcoreaddons`) were updated to use the `libsForQt5` namespace, improving compatibility and maintainability.

**Build and packaging improvements:**

* The download URL for the `.deb` source was corrected to use the proper filename format (`bcompare-${version}_amd64.deb`).
* The build script was updated to reference the correct binary name (`bcompare`) in the `substituteInPlace` command, ensuring proper patching.

**Top-level package reference update:**

* The package reference in `all-packages.nix` was removed, likely to be replaced by a new reference in the by-name structure or to avoid duplication.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/496234
base-commit: ce994f1a7f2add534dec7e83217ed6f5c5a16d1d
