From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] freeipa,sssd: migrate to by-name
Date: Tue, 03 Mar 2026 16:15:02 +0000
Message-ID: <496259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496259
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `freeipa` and `sssd` by moving their Nix expressions to a new location, updating their dependencies for clarity and correctness, and improving maintainability by centralizing overrides and simplifying the top-level package list. The most important changes are grouped below.

**Refactoring and Relocation:**

* Moved `freeipa` and `sssd` package definitions from `pkgs/os-specific/linux/` to `pkgs/by-name/fr/freeipa/package.nix` and `pkgs/by-name/ss/sssd/package.nix` respectively, aligning with the new package organization.

**Dependency and Override Improvements:**

* Updated dependency names for clarity and accuracy (e.g., replaced `kerberos` with `krb5`, `sasl` with `cyrus_sasl`, `samba` with `samba4`, and `python3` with `python3Packages`).

* Centralized and explicitly defined package overrides (e.g., `krb5.override { withVerto = true; }`, `samba4.override { enableLDAP = true; }`) within the package expressions instead of the top-level package list.
* Ensured both `freeipa` and `sssd` use the same Python version for compatibility.

**Simplification of Top-Level Package List:**

* Removed custom overrides for `freeipa` and `sssd` from `all-packages.nix`, relying on the new, self-contained package definitions.

**Minor Fixes and Cleanups:**

* Fixed usage of the `mainProgram` in `versionCheckProgram` for `freeipa` and removed redundant fields.

* Adjusted Perl dependency for `sssd` by inheriting `Po4a` from `perlPackages` and updating references.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/496259
base-commit: 6dee6078e84aa270c9ed531e049e398e35931656
