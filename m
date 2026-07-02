From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] _2bwm: migrate to by-name, switch to finalAttrs, strictDeps, structuredAttrs
Date: Thu, 02 Jul 2026 13:57:22 +0000
Message-ID: <537812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537812
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `2bwm` by moving its package definition to the by-name directory, modernizing the derivation, and improving configuration flexibility. The most significant changes are summarized below:

**Package relocation and refactoring:**

* Moved the `2bwm` package definition from `pkgs/applications/window-managers/2bwm/default.nix` to `pkgs/by-name/_2/_2bwm/package.nix` to follow the by-name directory structure.

* Refactored the derivation to use the `finalAttrs` argument style and enabled `__structuredAttrs` for better attribute handling.

**Configuration and patching improvements:**

* Changed patch configuration: patches are now specified via the `config."2bwm".patches` attribute within the derivation, rather than being passed as an argument or set in `all-packages.nix`. This allows for more flexible and declarative user overrides. [[1]](diffhunk://#diff-e4cb17637bed169041fb258a29afcaeed3642662021ae363c79d1f88252caf1dL14-R29) [[2]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L8420-L8423)

**Nixpkgs plumbing:**

* Removed the `_2bwm` package definition from `pkgs/top-level/all-packages.nix`, as it is now handled by the by-name directory mechanism.

**Minor improvements:**

* Set `strictDeps = true` and updated the fetcher to use the `tag` and `hash` attributes for better reproducibility and clarity.

* Updated the maintainers and platforms metadata section for clarity and consistency.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/537812
base-commit: 974e2502e5d32828f9266d2dc88e1d1b048478c1
