From: "pablodz" <pablodz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?bun:_1.3.13_in_nixpkgs_vs_1.4.0_upstream_=E2=80=94_the_compile-?= =?utf-8?q?under-nix_blocker_on_#519796_is_fixed_upstream?=
Date: Fri, 21 Aug 2026 18:55:08 +0000
Message-ID: <555162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555162
X-GitHub-Login: pablodz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Disclosure**, per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this report was prepared with **Claude Code (claude-opus-5)** under my direction. It was missing from the original text; added by edit. The hash and reproducer checks below were run programmatically (`nix store prefetch-file`, `nix build`) rather than asserted by the model.

### Current state

`bun` in nixpkgs is at **1.3.13**. Upstream released **1.4.0** on 2026-08-20.

[#519796](https://github.com/NixOS/nixpkgs/pull/519796) has been carrying this bump since 2026-05-13 (retargeted from 1.3.14 to 1.4.0 on 2026-08-20). It is CI-green and `mergeable: clean`, but has been kept **in draft** for three months, so it cannot be reviewed or merged.

### The reason it was held is now resolved upstream

The bump was held because binaries produced by `bun build --compile` segfaulted under nix, breaking downstream consumers (`opencode`, `filen-cli`, `gitlab-duo`, `ghui`) — tracked in [oven-sh/bun#31023](https://github.com/oven-sh/bun/issues/31023).

Root cause, per upstream: `autoPatchelfHook` inserts an extra writable `PT_LOAD` at the front of the program-header table, and `write_bun_section` extended *that* segment instead of the one containing `.bun`, producing overlapping `PT_LOAD`s that segfault at `execve`.

The fix — [oven-sh/bun#31024](https://github.com/oven-sh/bun/pull/31024), *"elf: pick the writable PT_LOAD that contains .bun, not the first one"* — was **merged 2026-07-29**, with a regression test that simulates the NixOS layout via `patchelf --set-interpreter`. The issue was closed the same day.

**1.4.0 (2026-08-20) therefore ships with the fix.** The `nixpkgs-review` runs in #519796 are from May and were done against 1.3.14; nobody has re-validated against 1.4.0.

### Verification

Built 1.4.0 from the #519796 derivation (`fetchurl` + `unzip` + `autoPatchelfHook`, i.e. the exact condition that triggered the bug) on `x86_64-linux`:

```
$ bun --revision
1.4.0+34cbb9a40
$ bun build --compile ./c.js --outfile ./cbin
  [2ms]  bundle  1 modules
[128ms] compile  ./cbin
$ ./cbin
compiled ok 1.4.0
$ echo $?
0
```

No segfault. The three source hashes for 1.4.0 were also verified independently with `nix store prefetch-file` and match those in #519796.

### What is still open

The 4 downstream packages that failed in the May review have **not** been re-checked against 1.4.0 — a fresh `nixpkgs-review pr` is still needed to confirm they build and run.

### Notes

Not filed to duplicate #519796 — its diff is correct and its author @delafthi did the hash work. The intent is to record that the stated blocker no longer applies, so the bump can move either by that PR leaving draft or by a fresh one.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555162
