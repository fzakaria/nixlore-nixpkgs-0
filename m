From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fetchurl, fetchgit: converge hash attributes and reference from `finalAttrs.hash`
Date: Fri, 21 Nov 2025 22:35:41 +0000
Message-ID: <463871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463871
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR makes the `hash`, passed from `fetchurl` to `stdenvNoCC.mkDerivation`, overridable via `<pkg>.overrideAttrs`. If applied, both `outputHash` and `outputHashAlgo` are determined by `finalAttrs.hash` and `lib.fakeHash`. This follows the consensus in issue #459651

To keep full backward compatibility, this PR exploits the obsolete but still supported hash format `<algorithm>:<body>` (the "colon hash") as the `finalAttrs.hash` representation for the legacy `outputHashAlgo` and `outputHash` pair. This preserves the previous `outputHash` and `outputHashAlgo` behaviour in most cases, with the only exception when `outputHash` is specified with a colon-hash.

Since [`nix-prefetch`](https://github.com/msteen/nix-prefetch) is probably the only tool that uses the colon-hash, and that `{ outputHash = "<algo>:<body>"; outputHashAlgo = null; }`, `{ outputHash = "<algo>:<body>"; outputHashAlgo = "<algo>"; }` and `{ outputHash = "<body>"; outputHashAlgo = "<algo>"; }` are all hash-equivalent, this change should be backward compatible.

Competing PR:
- #459487 (That PR makes all `sha1`, `sha256`, `sha512`, and `hash` overridable with `<pkg>.overrideAttrs`)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/463871
base-commit: 00d44f20900426be4df9edc33d0f2fc39eadd7d7
