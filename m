From: "pablodz" <pablodz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_bun:_1.3.13_in_nixpkgs_vs_1.4.0_upstream_=E2=80=94_the_comp?= =?utf-8?q?ile-under-nix_blocker_on_#519796_is_fixed_upstream?=
Date: Sat, 22 Aug 2026 00:09:23 +0000
Message-ID: <555162.c5376666768@nixpkgs.nixlore.dev>
In-Reply-To: <555162@nixpkgs.nixlore.dev>
References: <555162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555162#issuecomment-5376666768
X-GitHub-Login: pablodz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as a duplicate of #519796, along with the PR it accompanied (#555163).

This issue should not have been filed separately: #519796 already tracks the bump, and what I had to report belonged as a comment there rather than as a new issue. Recording the outcome here so it is not lost:

**The blocker on #519796 is resolved upstream.** The bump was held because `bun build --compile` produced segfaulting binaries under `autoPatchelfHook`, breaking `opencode`, `filen-cli`, `gitlab-duo` and `ghui` ([oven-sh/bun#31023](https://github.com/oven-sh/bun/issues/31023)). Upstream fixed it in [oven-sh/bun#31024](https://github.com/oven-sh/bun/pull/31024) — `write_bun_section` now picks the writable `PT_LOAD` that contains `.bun` instead of the first one — merged 2026-07-29 and shipped in 1.4.0 (2026-08-20).

**Verified locally on `x86_64-linux`**, full output in [this comment](https://github.com/NixOS/nixpkgs/pull/555163#issuecomment-5376662838):

- `nixpkgs-review`: 28 packages built, 1 failed. All four packages that failed the May review now build and run.
- The single failure, `kilo`, fails identically on master with bun 1.3.13 — pre-existing, and unrelated to the bun version.
- The `bun build --compile` reproducer no longer segfaults on a binary that went through `autoPatchelfHook`.

**Not covered:** `aarch64-linux` and `aarch64-darwin`, and 9 packages that were skipped rather than built (the `electron-unwrapped` consumers, heavy Rust/.NET builds, and `anytype`, whose FOD is broken on master independently — see #549854).

Apologies for the duplicate. @delafthi, the diff on #519796 still applies cleanly and the reason it was held no longer seems to hold.

*Disclosure, per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this comment was drafted with Claude Code (claude-opus-5) at my direction.*
