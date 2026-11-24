From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] haskellPackages: Enable __structuredAttrs by default
Date: Tue, 24 Nov 2026 13:24:56 +0000
Message-ID: <592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592570
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable `__structuredAttrs` in the haskell builder by default, and fix all the places that (ab)used classic text interpolation for flags. This rebuilds basically all of haskell. But it is necessary in the long run, since currently adding a haskell executable to `all-packages.nix` needs to jump through some hoops because `__structuredAttrs` is required to be true for new top level packages: https://github.com/NixOS/nixpkgs/pull/579257

The mechanical change is basically ensuring that all attrs that are passed in as flags are passed in a way that doesn't break the expectation of one string = one flag. So several flags in a string, or empty strings for no flags etc. must be cleaned up. Luckily it is possible to do this in a somewhat backwards compatible way such that the haskell builder both accepts structured attrs and the classic text interpolation.

For downstream users this should usually not break, unless they do something special with their configure/haddock/... flags. If they do, and their build breaks, they have the option of disabling structured attrs, or cleaning up their derivation.

I built several different packages with different flags and overrides enabled, it seems to work fine.

This builds on work by @SFrijters (https://github.com/NixOS/nixpkgs/pull/502579 and https://github.com/NixOS/nixpkgs/pull/473813).

## Prerequisites

* [x] https://github.com/NixOS/nixpkgs/pull/592520 is a prerequisite, should be merged (and `master` then merged into `haskell-updates`) first. I currently added as a merge commit, will remove again later in a rebase if that's ok.
* [x] https://github.com/NixOS/nixpkgs/pull/593513

All work done and understood by myself, with AI assistance for research and planning.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592570
base-commit: bac978e34c99d6c0be4b32a1638e43e7cc591369
