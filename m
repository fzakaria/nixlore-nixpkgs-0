From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] jwm, jwm-settings-manager: migrate jwm
Date: Wed, 18 Feb 2026 19:53:26 +0000
Message-ID: <491851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491851
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `jwm` and `jwm-settings-manager` by moving their package definitions to the `by-name` directory and updating them to use the modern `finalAttrs` style for `stdenv.mkDerivation`. It also updates how these packages are referenced in `all-packages.nix`. The changes improve maintainability and align the codebase with current Nixpkgs conventions.

**Package refactoring and modernization:**

* Moved `jwm` and `jwm-settings-manager` package definitions from `pkgs/applications/window-managers/jwm/` to `pkgs/by-name/jw/`, renaming the files accordingly.

* Updated both packages to use the `finalAttrs` argument style in `stdenv.mkDerivation` for improved clarity and future compatibility.

**Source attribute improvements:**

* For `jwm`, replaced the deprecated `rev` attribute with `tag` and referenced the version from `finalAttrs`, making the fetch expression more robust.
* For `jwm-settings-manager`, updated the `src` fetcher to use the correct `url` and switched from `sha256` to the preferred `hash` attribute.

**Top-level package set cleanup:**

* Removed old references to `jwm` and `jwm-settings-manager` from `all-packages.nix`, as these packages are now handled via the `by-name` mechanism.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/491851
base-commit: 1c07ab92f1a74d89b8cbc75e8e6717864d0d6845
