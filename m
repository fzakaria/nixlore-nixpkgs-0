From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] kuma{,-experimental,ctl,-cp,-dp}: migrate to by-name, preserve override behavior
Date: Tue, 07 Apr 2026 14:48:35 +0000
Message-ID: <507629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507629
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request restructures the packaging of Kuma and its components, moving their definitions to a new location and updating how they are referenced in the package set. It also updates the version and hash for the `unstructured-api` package.

**Kuma packaging refactor:**

* Moved Kuma and its component package definitions (`kuma`, `kuma-cp`, `kuma-dp`, `kumactl`, `kuma-experimental`) from `pkgs/applications/networking/cluster/kuma` to `pkgs/by-name/ku/kuma` and split each component into its own `package.nix` file for improved modularity and clarity.

* Updated `all-packages.nix` to reference the new package locations and removed the old inlined definitions. (`[pkgs/top-level/all-packages.nix

**Kuma build configuration:**

* Changed the default value of `isFull` from `false` to `true` in the main `kuma` package definition, making the full build the default. (`[pkgs/by-name/ku/kuma/package.nix

**Unstructured API update:**

* Updated `unstructured-api` to version 0.1.2 and changed its source hash to match the new version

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
GitHub: https://github.com/NixOS/nixpkgs/pull/507629
base-commit: d27747f75120c1dd26a4a26d270117ca91866d76
