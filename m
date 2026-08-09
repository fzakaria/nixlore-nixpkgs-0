From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: 0.3.4 -> 0.6.25, add Linux support
Date: Sun, 09 Aug 2026 19:17:13 +0000
Message-ID: <550846.c5233404112@nixpkgs.nixlore.dev>
In-Reply-To: <550846@nixpkgs.nixlore.dev>
References: <550846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550846#issuecomment-5233404112
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You were right — the logs are public; my fetch was at fault. `gh api .../logs` exits 1 with an empty body and *"the response contains terminal escape sequences"*, which I misread as no access. `gh run view --job ... --log` reads it fine.

**Short version: the failure is pre-existing on `master` and unrelated to this PR. It bisects to `270c9c9792ee` ("check-meta: cache allowUnfree").**

`config-nix-unit` is 7/8. The failing case is `testStandaloneConfigFunctionPkgs`, which imports nixpkgs with `config` as a function of `pkgs` and reads `config.allowUnfree` back out:
```
… while evaluating a branch condition at …/pkgs/stdenv/booter.nix:107:9
… while evaluating the option `allowUnfree':
… while evaluating definitions from `nixpkgs.config':
error: infinite recursion encountered
```
Since that is an **evaluation** failure, it reproduces on Linux just by setting `system`:
```
nix-instantiate --eval --strict --expr '(import <checkout> {
  system = "aarch64-darwin";
  config = { pkgs, lib, ... }: { allowUnfree = lib.isAttrs pkgs; };
}).config.allowUnfree'
```
|                               | `x86_64-linux` | `aarch64-darwin`   |
| ----------------------------- | -------------- | ------------------ |
| pristine `master` (`0fd946d`) | `true`         | infinite recursion |
| this PR's branch              | `true`         | infinite recursion |

Identical with and without this PR.

Bisecting `e701ff054bbf..38bba8d156fd` (1537 commits, 10 steps, no skips) lands on **`270c9c9792ee` — "check-meta: cache allowUnfree"** (2026-08-01), one line in `pkgs/stdenv/generic/check-meta.nix`:
```diff
-    attrs: hasUnfreeLicense attrs && !allowUnfree && !allowUnfreePredicate attrs;
+    if allowUnfree then _: false else attrs: hasUnfreeLicense attrs && !allowUnfreePredicate attrs;
```
The mechanism is short-circuiting rather than binding time. The old form evaluates `hasUnfreeLicense attrs` first, so for a **free** package `&&` short-circuits and `allowUnfree` is never forced — and during stdenv bootstrap every package checked is free. The new form tests `allowUnfree` up front for every package, so `config` is always forced, which is a cycle whenever `config` is itself a function of `pkgs`. Confirmed causal at that commit: checking out `270c9c9` and restoring only `check-meta.nix` from its parent makes the same expression evaluate `true`.

No open issue tracks this, so I am filing one, along with a fix that keeps the caching but restores the short-circuit (`hasUnfreeLicense attrs && !allowUnfree && …`). Verified locally: `aarch64-darwin` evaluates `true` again, `pkgs/test/config-nix-unit` goes 8/8, and unfree gating is unchanged across `allowUnfree` / `allowUnfreePredicate` / `allowUnfreePackages`. I will link it here once it is up.

None of this blocks this PR — `openlogi` itself built on all four platforms.
