From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tellico: migrate to by-name, modernize derivation
Date: Fri, 06 Feb 2026 15:06:23 +0000
Message-ID: <487645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487645
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and modernizes the packaging of the `tellico` application. The package definition is moved to the new by-name directory structure, and dependencies are updated to use the `kdePackages` set for improved maintainability and consistency. The old reference in the top-level package list is removed.

**Package relocation and modernization:**

* Moved the `tellico` package definition from `pkgs/applications/misc/tellico/default.nix` to `pkgs/by-name/te/tellico/package.nix`, updating the file to follow the new by-name structure.
* Updated the package to use dependencies from the `kdePackages` set (e.g., `kdePackages.karchive`, `kdePackages.kdoctools`) instead of referencing them individually, simplifying maintenance and improving consistency.
* Changed the derivation style to use the `finalAttrs` pattern for improved Nixpkgs compatibility.

**Top-level package list cleanup:**

* Removed the old `tellico` entry from `pkgs/top-level/all-packages.nix`, as it is now managed through the new by-name packaging system.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/487645
base-commit: 3df61a64ee4a6624b3beb200eedff65fc029d738
