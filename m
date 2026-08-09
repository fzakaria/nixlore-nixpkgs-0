From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: check-meta: infinite recursion when Nixpkgs `config` is a function of `pkgs` (aarch64-darwin)
Date: Sun, 09 Aug 2026 19:23:22 +0000
Message-ID: <550879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550879
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

`master` at `c89bab9ae1dc` (also reproduced at `0fd946d51539` and `38bba8d156fd`).

### Describe the bug

Evaluating Nixpkgs with `config` defined as a **function of `pkgs`** fails with `error: infinite recursion encountered` on `aarch64-darwin`. That is the form `pkgs/test/config-nix-unit.nix` covers in `testStandaloneConfigFunctionPkgs`, so `tests.config-nix-unit` fails there (7/8) while passing on Linux.

It surfaces as a red `nixpkgs-review` on unrelated pull requests, since `config-nix-unit` lands in almost every impacted set.

### Steps to reproduce

It is an *evaluation* failure, so it reproduces from any platform by setting `system`:
```console
$ nix-instantiate --eval --strict --expr '(import <nixpkgs> {
    system = "aarch64-darwin";
    config = { pkgs, lib, ... }: { allowUnfree = lib.isAttrs pkgs; };
  }).config.allowUnfree'
error: infinite recursion encountered
```
|                           | `x86_64-linux` | `aarch64-darwin`   |
| ------------------------- | -------------- | ------------------ |
| `master` (`c89bab9ae1dc`) | `true`         | infinite recursion |
| `270c9c9792ee^`           | `true`         | `true`             |

### Expected behaviour

`true`, as on `x86_64-linux` and as `testStandaloneConfigFunctionPkgs` asserts.

### Relevant log output
```
… pkgs/stdenv/generic/make-derivation.nix:983
… pkgs/stdenv/generic/check-meta.nix:472
… pkgs/stdenv/generic/check-meta.nix:177   if allowUnfree then
… pkgs/stdenv/generic/check-meta.nix:73    allowUnfree = config.allowUnfree || …
… while evaluating the option `allowUnfree':
… while evaluating definitions from `nixpkgs.config':
… while evaluating a branch condition at pkgs/stdenv/booter.nix:107:9
error: infinite recursion encountered
```
### Additional context

Bisected across `e701ff054bbf..38bba8d156fd` (1537 commits, 10 steps, no skips) to **270c9c9792ee**, "check-meta: cache allowUnfree", from #548898:
```diff
-    attrs: hasUnfreeLicense attrs && !allowUnfree && !allowUnfreePredicate attrs;
+    if allowUnfree then _: false else attrs: hasUnfreeLicense attrs && !allowUnfreePredicate attrs;
```
The difference is short-circuiting rather than caching. The original tests `hasUnfreeLicense attrs` first, so for a **free** package `&&` short-circuits and `allowUnfree` is never forced — and every package consulted during stdenv bootstrap is free. The new form reads `allowUnfree` up front for every package, so `config` is always forced, which is a cycle when `config` is itself a function of `pkgs`.

Confirmed causal: at `270c9c9792ee`, restoring only `pkgs/stdenv/generic/check-meta.nix` from its parent makes the expression above evaluate `true` again.

@llakala — no criticism intended, the caching in #548898 is a good change and this is an easy strictness edge to miss; flagging it because you have the most context on that series. A few of its other commits hoist conditions the same way, so they may be worth a second look for the same pattern.

I have a fix that keeps the predicate caching while restoring the short-circuit, and will open it shortly.

### System metadata

Evaluated from `x86_64-linux` with `system = "aarch64-darwin"`; the failure is in evaluation, not in a builder.

### Notify maintainers

@llakala

### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a duplicate of an existing issue.
- [X] I assert that I have read the NixOS Code of Conduct and agree to abide by it.

---

Prepared with AI assistance (Claude Code, `claude-opus-5`), including this report. I have reviewed the findings and am accountable for them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550879
