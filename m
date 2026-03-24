From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libbass,libbass_fx,libbassmidi,libbassmix: migrate to by-name
Date: Tue, 24 Mar 2026 00:12:59 +0000
Message-ID: <502872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502872
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `libbass` family of proprietary audio libraries by splitting the previously monolithic `libbass` package into four separate packages: `libbass`, `libbass_fx`, `libbassmidi`, and `libbassmix`. Each package now has its own dedicated file under `pkgs/by-name/li/`, improving maintainability and clarity. The top-level package definitions are updated to reference these new split packages.

**Package refactoring and modularization:**

* Split the monolithic `libbass` package (previously in `pkgs/development/libraries/audio/libbass/default.nix`) into four individual packages: `libbass`, `libbass_fx`, `libbassmidi`, and `libbassmix`, each with its own `package.nix` file under `pkgs/by-name/li/`. This makes maintenance and updates easier.

**Build and packaging improvements:**

* Each new package file clearly defines the appropriate `.so` library mapping for supported platforms, the correct header file, and the installation steps, ensuring more robust and explicit packaging for each variant.

**Top-level package set update:**

* Updated `pkgs/top-level/all-packages.nix` to reference the new split packages instead of the old monolithic package, ensuring the package set uses the new structure.

This refactor improves clarity, maintainability, and future extensibility of the `libbass` audio library packages.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/502872
base-commit: 9d6804158e33badf985a55ce4922c1d2da1e583c
