From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lib.options.optionAttrSetToDocList: add `visible = "transparent"`
Date: Wed, 10 Sep 2025 13:54:30 +0000
Message-ID: <441782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441782
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It came up in [a](https://github.com/nix-community/nixvim/pull/3670#issuecomment-3273219347) [discussion](https://github.com/nix-community/nixvim/pull/3670#discussion_r2336614883) that there is a way to mark an option as invisible, or an option's sub-options, but not a way to mark an option as invisible _without_ hiding its sub-options.

Technically, you can mark an option as `internal`, and this will have a similar effect. That's because, currently, `optionAttrSetToDocList` will not check `internal` when deciding whether to recurse into sub-options. However that feels like an implementation detail that I'm uncomfortable relying on. According to their docs, `visible` and `internal` have subtly different semantics, too; so I'm uncomfortable using them interchangeably.

This PR expands the test suite to explicitly test how `optionAttrSetToDocList` handles `visible` and `internal`, then adds a new `visible = "transparent"` value. This new value is used to indicate that the option is not visible, but its sub-options are.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
    - [x] `nix-build lib/tests/release.nix`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/441782
base-commit: a1b4ee54d5cf4bf97eb67e850ebbdba4156d7a7c
