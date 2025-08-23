From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] makeModulesClosure: Add allowEmpty to harden against modules vanishing
Date: Sat, 23 Aug 2025 22:41:54 +0000
Message-ID: <436304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436304
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes in https://github.com/NixOS/nixpkgs/pull/423933 caused previously working calls to `pkgs.makeModulesClosure` to produce empty outputs, when paired with `allowMissing = true;`.

In turn, this broke boot in those systems, as instead of having kernel modules (as one would expect), instead there was nothing to load.

This is not only a weird edge case, as due to how the options compose in the NixOS modules system, `allowMissing` ~~is~~ was de-facto required in some use-cases. (See e.g. https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-1008362877 )

The choice of `allowEmpty` being set to `false` by default matches the default assumptions from `allowMissing`: something should be produced.

This *may* break some builds, but it will break them at build time, rather than breaking boot. In this situation setting `allowEmpty` will be the solution to fix this issue.

This is a tradeoff: break the usage of `makeModulesClosure` at build time for those that wanted an empty output, or break the usage of `makeModulesClosure` at boot for the others.

The latter is much much much preferrable, since it prevents problematic situations where a remote system is stuck not booting, without remote hands. The former situation will only be groan-inducing.

This change was tested with Mobile NixOS. Between https://github.com/NixOS/nixpkgs/pull/423933 and this change, it *will* produce broken stage-1 systems for modular kernels. With this change, it breaks the builds. ***This is as expected.***

* * *

(Previous section is the main commit's message, reproduced verbatim.)

I have also updated the `makeModulesClosure` to slightly document what the arguments mean, and also updated the related error message so it is obvious what is happening, and what can be done.

* * *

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
GitHub: https://github.com/NixOS/nixpkgs/pull/436304
base-commit: 1f20c9515cd245ca1e684699917a817d7c5f5206
