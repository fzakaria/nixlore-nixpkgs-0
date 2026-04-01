From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ibm-plex: 1.1.0 -> 0-unstable-2026-02-12, refactor, add maintainer magicquark
Date: Wed, 01 Apr 2026 04:57:55 +0000
Message-ID: <505549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505549
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# ibm-plex: 1.1.0 -> 0-unstable-2026-02-12

## Update to Packaging

Presently, `ibm-plex` is pinned to version `1.1.0`. The packaging of the font assumes that each font family is updated in lock-step, but this is no longer true. In the [upstream repository](https://github.com/IBM/plex), each font family has its own release and its own version number, for example:
- [IBM Plex Sans JP 3.0.0](https://github.com/IBM/plex/releases/tag/%40ibm%2Fplex-sans-jp%403.0.0)
- [IBM Plex Sans Condensed 2.0.0](https://github.com/IBM/plex/releases/tag/%40ibm%2Fplex-sans-condensed%402.0.0)
- [IBM Plex Sans Variable 0.2.0](https://github.com/IBM/plex/releases/tag/%40ibm%2Fplex-sans-variable%400.2.0)

Updated fonts have recently been released, and thus `nixpkgs` is out of date.

In this update, instead of using one derivation with multiple `srcs`, an individual derivation is created for each font. These derivations are then merged into a collective `ibm-plex` package using `symlinkJoin`. This allows for each font to be versioned individually.

Note that as there is not one single canonical version number for `ibm-plex` collectively, I have updated the version of `ibm-plex` to be unstable.

## Added Maintainer

I have added myself as a maintainer.

## Updated Update Script

I have updated the `meta.passthru.updateScript` to update each font individually.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/505549
base-commit: 07c38d21e9ea6a3ae3fe0092d9974a00ee6d466a
