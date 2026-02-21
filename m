From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] compactor: migrate to by-name, modernize derivation
Date: Sat, 21 Feb 2026 22:35:08 +0000
Message-ID: <492876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492876
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes the packaging for the `compactor` tool, updates its dependency handling, and improves consistency in version referencing. The most significant changes are the migration of the package to a new directory structure, the switch to a specific protobuf version, and cleanup of top-level package definitions.

**Packaging and dependency updates:**

* Migrated the `compactor` package definition from `pkgs/applications/networking/compactor/default.nix` to `pkgs/by-name/co/compactor/package.nix`, aligning with the new directory structure.

* Updated the protobuf dependency to use `protobuf_21` instead of the generic `protobuf`, ensuring compatibility and consistency.

* Changed the reference from `rev = version` to `tag = finalAttrs.version` in the GitHub fetcher for clarity and correctness.
* Updated the changelog URL to use `finalAttrs.version` for improved attribute referencing.

**Top-level package cleanup:**

* Removed the explicit `compactor` package definition from `pkgs/top-level/all-packages.nix`, as it is now handled by the new directory structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/492876
base-commit: e48d48fe497d2713b94c191e2655d86222553ad9
