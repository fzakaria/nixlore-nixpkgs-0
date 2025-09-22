From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/75] various: lib usage improvements
Date: Mon, 22 Sep 2025 23:30:43 +0000
Message-ID: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR goes over a few files and cleans up some lib usage patterns:

#### Prefer `removeAttrs` over `filterAttrs` when removing keys by name

Reason: Shorter, communicates intent better, `removeAttrs` is a builtin

#### Prefer `concatMap` over `flatten + map` and `concatLists + map`

Reason: Shorter, `concatMap` is a builtin

#### Prefer `elem` over `any` when testing for inclusion in list

Reason: Shorter, communicates intent better

#### Prefer explicit `(_: ...)` constructors over `lib.const`

Reason: `lib.const` adds an extra indirection, and can often be more confusing to read than a function that ignores its parameter.

#### Prefer `attrNames` and `attrValues` over `mapAttrsToList`

Reason: Shorter, communicates intent better, both replacements are builtins

#### Prefer more specialized functions over `foldl` and `foldr` where available

Reason: Usually shorter, communicates intent better.

#### Prefer `concatLists` over `flatten` where no recursive flattening is needed

Reason: `concatLists` is a builtin

Note that there are a bunch of python packages with this pattern that I have avoided due to there being so many. Might open a separate PR for those.

#### Other

There are some other one or two-off refactors in there that doesn't match the patterns described above. That includes some noop removals, refactors of more complex expressions and uncommon patterns that doesn't show intent well or has an easier equivalent.

----

Unfortunately, I haven't been able to find a good way to eval all of these since most are behind `mkIf cfg.enable` expressions. I have tried to be careful to ensure that all fixes are valid, but there might be a miss or two somewhere.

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
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/445357
base-commit: 8e8a7943800de66a7e23052514dcb42ac4463546
