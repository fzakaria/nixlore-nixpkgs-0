From: "Seercat3160" <Seercat3160@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib Request: `lib.mkIfElse`
Date: Sun, 08 Nov 2026 00:04:32 +0000
Message-ID: <584757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584757
X-GitHub-Login: Seercat3160
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Request

I would appreciate it if a  function `mkIfElse cond ifContent elseContent` was added to `lib.modules`.
It would be used in the same manner as `mkIf` except also taking a third argument which is used if the condition is `false`.

I think this should be in `lib`, especially since nixlang itself has `if-then-else`.

## Background

When writing modules for NixOS configuration, `lib.mkIf` is used instead of nixlang's `if-then-else`,
so that the module system can work its magic and prevent infinite recursion that would otherwise occur.

However, [`mkIf`](https://github.com/NixOS/nixpkgs/blob/f9a75f41be3a74eab55d3a7679d34ad6cc0da977/lib/modules.nix#L1618) only takes a condition and the content to use if that condition is true.
There is no possibility to provide content akin to an `else` expression.

The idea of adding this to `lib` has been [mentioned on Discourse](https://discourse.nixos.org/t/mkif-vs-if-then/28521/6) but as far as I can tell, nothing came of it.

## Alternatives

It is possible to get the desired result with a combination of `mkMerge` and `mkIf`.

## Tickboxes

- [x] I have checked that this doesn't already exist on unstable.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [X] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584757
