From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] stdenv/problems: only run problem if it's not ignored
Date: Wed, 13 May 2026 00:57:10 +0000
Message-ID: <519600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519600
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problems system was designed with an oversight - this bit of code:
```nix
  all (
    problem:
    problem.condition attrs -> handlerForProblem pname problem.kindName problem.kindName == "ignore"
  ) automaticProblemsConfigCache
```
calls `problem.condition` on every problem, before checking if the problem is ignored. This is specifically meaningful in a nixpkgs context, because `maintainerless` is _not_ on by default, but it is in `automaticProblems`. This makes every package check that it has nonempty maintainers when it doesn't have to. What's more, packages with empty maintainers have to call `handlerForProblem` unnecessarily, which allocates memory, calls some primops, and requires several function calls.

I originally just tried swapping the order of the conditions - but this made things a lot worse, since it now ran `handlerForProblem` (with its own overhead) on non-broken packages. Instead, I filter the problems to only those that that are defined and non-ignored. This checks both `problems.matchers` and `problems.config`, while being a constant-time operation only done once.

In the future, I hope to make `handlerForProblem` less punishing. As it stands, the function performs a lot of unnecessary logic on every single derivation, when it has all of the data ahead of time, and could do much less.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519600
base-commit: 7f3aafc3004c6504f18f594c06c0daed430da5fa
