From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] putty: migrate to by-name, use strictDeps, structuredAttrs, finalAttrs
Date: Wed, 08 Jul 2026 20:36:38 +0000
Message-ID: <539712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539712
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `putty` in Nixpkgs. The package definition has been moved and modernized, with improvements to platform handling and attribute structure. The most important changes are:

**Refactoring and File Organization:**
* Moved and renamed the `putty` package definition from `pkgs/applications/networking/remote/putty/default.nix` to `pkgs/by-name/pu/putty/package.nix`, following the new package organization scheme.

**Platform and Dependency Handling:**
* Updated the logic for selecting the GTK3 dependency: now uses `gtk3-x11` on Darwin (macOS) and `gtk3` elsewhere, encapsulated in a local binding (`gtk3'`).
* Removed the redundant platform-specific override for `gtk3` from `all-packages.nix`, as this logic is now handled inside the package definition.

**Modernization and Best Practices:**
* Updated the derivation to use the `finalAttrs` argument style, added `strictDeps = true` and `__structuredAttrs = true` for better build hygiene and attribute structure.
* Improved URL templating in the `src` attribute to use `finalAttrs.version` for consistency and clarity.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539712
base-commit: 6b99836f9c21c01fc6ca183ec3ce0e32c93d7f06
