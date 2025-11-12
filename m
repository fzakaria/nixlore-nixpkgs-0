From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.makeOverridable: preserve constructor override and metadata attributes
Date: Wed, 12 Nov 2025 20:03:47 +0000
Message-ID: <461032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461032
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The local `lib.makeOverridable` for fetchers (added by PR #158968) drops the metadata attributes `lib.extendMkDerivation`attaches to the fetchers.

This PR fixes `lib.makeOverridable` to preserve the additional attributes. when the function to decorate is a callable attribute set.

### Background

During the pre-`finalAttrs` era, PR #158968 uses `lib.makeOverridable` to add a custom overrider `override` to the result FOD of several fetchers in order to workaround the limitation of `<pkg>.overrideAttrs`.

However, `lib.makeOverride` was initially designed to be used by `callPackage` and provide the typical `<pkg>.override` interface, which doesn't take into account functions that has already been called with `callPackage` or callable attribute set containing extra attribuets (e.g., the ones defined with `lib.extendMkDerivation`).

Considering that those custom overriders will  stay in Nixpkgs for quite some time, `lib.makeOverridable` should be able to handle those edge cases.

### Quick validation

* Evaluate `pkgs.fetchgit`. After this change, the `lib.extendMkDerivation`-provided metadata attributes (`constructDrv`, `excludeDrvArgNames`, `extendDrvArgs`, `transformDrv`) will show up.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/461032
base-commit: c438b2cb3de520bb6c9c03e67294f9a5f6551fdb
