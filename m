From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Thu, 11 Sep 2025 15:33:27 +0000
Message-ID: <442066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP for "structured aliases in by-name".

Features:
- Aliases are managed via `by-name/`.
- Aliases are release-bound, not date-bound.
- Conversion to throw / removal is forced via CI.
- Throwing aliases can be filtered out with `x.type != "error"` or `lib.isDerivation x`
- `callPackage` prevents alias arguments.
- `lib.meta.availableOn ... pkgs.<alias>` fails, too, if somebody works around the `callPackage` limitation.
- Should support non-by-name package sets (not tested, yet)

The first commit converts some aliases - two of these fail CI immediately, The last two commits fix that.

TODO:
- [ ] Improve the API / custom messages / default messages etc.
- [ ] Documentation
- [ ] Script for conversion / removal of aliases
- [x] Implement example for non-by-name package set
- [x] Performance testing / optimization

The design of "by-name returns an attrset" is extensible. I'm thinking we could represent package sets in by-name in the future with something like `type = "scope"` or so - working towards unified APIs / tools / design of package sets.

Supersedes #441492. More discussion in #441108.

WDYT, @emilazy?

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/442066
base-commit: 1e00b0af385ec7d08ef741a29c424164455e2e8a
