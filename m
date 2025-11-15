From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] fetchFromGitProvider: init with `<pkg>.overrideAttrs` that dynamically switch fetchers
Date: Sat, 15 Nov 2025 20:12:22 +0000
Message-ID: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces `fetchFromGitProvider`, a general foundation for all other `fetchFrom<Git hosting provider>` constructors.

Not only can it choose between `fetchgit` (for Git-related features) and `fetchgit` (for hash stability) automatically, but it can optionally switch between `fetchgit` and `fetchzip` dynamically after `<pkg>.overrideAttrs` overriding based on the overridden arguments.

Such a black magic depends on the fact that `fetchurl`, `fetchzip`, and `fetchgit` *pass arguments unconditionally* (i.e., without the `lib.optionalAttrs` part of `stdenv.mkDerivation ({ ... } // lib.optionalAttrs myCondition { ... })`).
By making `fetchgithub` pass unconditionally to `fetchgit`, `fetchzip`, and `stdenvNoCC.mkDerivation`, dynamic switching is achievable.

The unconditional passing to `stdenvNoCC.mkDerivation` uses `null` as the generic hole-filling default value, and the unconditional passing to `fetchgit` is done in a depending PR listed below.

As the arguments passing to the bottom `stdenvNoCC.mkDerivation` is predictable, this PR utilise the `<build helper>.expectDrvArgs` attribute provided by `fetchurl`, `fetchzip`, and `fetchgit`.

Due to dynamic switching of fetchers being and the `null`-hole-filling argument set being larger than a simple argument set passed to individual fetchers, `fetchFromGitProvider` implements two ways of backend fetcher choosing -- `fetchFromGitProviderDynamic` and `fetchFromGitProviderSimple`, and construct the result derivation with `fetchFromGitProviderSimple` without the dynamic switching capability, and then attach the `<pkg>.overrideAttrs` from an alternative result derivation constructed with `fetchFromGitProviderDynamic`.

This chimera style of implementation might results in the `pkg != pkg.overrideAttrs { }` surprises, but it eliminates possible computational overhead (from +15% to <+%1).

Depending PRs:
- #553249
- #553251
- #553631

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/462034
base-commit: 638551ec806da6c45da79eb35c47d5d2d73ffb61
