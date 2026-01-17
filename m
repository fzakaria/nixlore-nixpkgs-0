From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openbox-menu: migrate to pkgs/by-name
Date: Sat, 17 Jan 2026 16:37:43 +0000
Message-ID: <481086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481086
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `openbox-menu` to use the new `by-name` directory structure and updates its build environment for consistency and maintainability. The most important changes are:

**Migration and Refactoring:**

* The `openbox-menu` package has been moved from `pkgs/applications/misc/openbox-menu/default.nix` to `pkgs/by-name/op/openbox-menu/package.nix`, aligning it with the by-name packaging convention.

**Build Environment Updates:**

* The build environment is switched from `stdenv` to `gccStdenv` throughout the package definition, including all relevant references such as `postPatch` and `makeFlags`. This ensures the package consistently uses the GCC toolchain.

* The derivation is updated to use the lambda form (`gccStdenv.mkDerivation (finalAttrs: { ... })`) instead of the legacy `rec` form, improving modern Nix code style.

**Hash and URL Standardization:**

* The `src` attribute now uses the `finalAttrs.version` variable for the URL and updates the hash to the new format, ensuring reproducibility and correctness.

**Package Set Integration:**

* The reference to `openbox-menu` is removed from `pkgs/top-level/all-packages.nix`, as the package is now managed via the by-name mechanism.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481086
base-commit: 60eb004cf86e0618c587162954278d6866cfa50f
