From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] top-level: simplify config module
Date: Fri, 24 Oct 2025 09:21:52 +0000
Message-ID: <455182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455182
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the `config` module evaluation was restricted, and the function-module case was handled manually with a `isFunction` check, which felt odd.

This PR simplifies how Nixpkgs handles the `config` module in `pkgs/top-level/default.nix`, allowing other module forms to be passed such as paths-to-module-files, modules with `options` or `imports`, modules accepting other module args, etc.

- Remove the manual check for whether `config` is a function and the explicit application of `{ pkgs }`.
- Import the module directly and provide `pkgs` via `specialArgs`.
- Use `specialArgs.pkgs` instead of `_module.args.pkgs` to avoid potential recursion issues.
- There should be no need to define a different `pkgs` within `configEval`.

This improves clarity and reduces unnecessary special-casing of `config` functions.

## Breaking change

**`config` can no longer be a function without `...`.**

If a user was previously using:
```nix
config = { pkgs }: { /* config */ };
```
then they must switch to:
```nix
config = { pkgs, ... }: { /* config */ };
```
Users relying on the old `{ pkgs }:` form will now see a failure like:
```
error: function 'config' called with unexpected argument 'config'
```
Unfortunately, this cannot be detected automatically because:
1. `builtins.functionArgs` does not distinguish between `{ pkgs }:` and `{ pkgs, ... }:`
2. `tryEval` cannot catch the "unexpected argument" error.

Since we're now in the 25.11 release window, this PR should be merged **after 25.11 is released**. The release note should be moved to the 26.05 release notes, assuming the change will not end up in 25.11.

## Caveats

The previous manual handling may have been an intentional guardrail: restricting `config` to a simple config-only form prevented user-supplied modules from declaring new options or importing additional modules, which could later conflict with new Nixpkgs options or features. This PR removes that restriction, so users can supply richer module forms.

There’s no evidence in the comments that this restriction was intentional, so this is speculative. If the restriction _is_ still relevant, or the breaking change is unacceptable, then this PR should not be merged.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/455182
base-commit: 43d2a552d4d1e07814e3400a5f2fcd8d9930a692
