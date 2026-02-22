From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] easycrypt,easycrypt-runtest: migrate to by-name, add ? overrides
Date: Sun, 22 Feb 2026 14:53:32 +0000
Message-ID: <493045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493045
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `easycrypt` in the Nixpkgs repository to simplify its dependency management and improve maintainability. The main change is moving the customization of the `why3` dependency directly into the `easycrypt` package definition, and updating references to the new location and naming.

Dependency management improvements:

* The `easycrypt` package now overrides the `why3` dependency locally in its `package.nix`, disabling IDE support and removing `coq` and `flocq` from `coqPackages`. This makes the dependency handling more explicit and easier to maintain.
* All references to `why3` in the build inputs are replaced with the locally overridden `why3'` to ensure consistency and correctness.

Repository structure and package referencing:

* The `easycrypt` package definition is moved from `pkgs/applications/science/logic/easycrypt/default.nix` to `pkgs/by-name/ea/easycrypt/package.nix`, and references in `all-packages.nix` are updated accordingly. This aligns with the new package organization scheme.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/493045
base-commit: b6f7f7d6a7a9bd5885710f497defdc9136aa34c0
