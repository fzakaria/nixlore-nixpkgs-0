From: "pablodz" <pablodz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Sat, 22 Aug 2026 00:09:00 +0000
Message-ID: <555163.c5376664499@nixpkgs.nixlore.dev>
In-Reply-To: <555163@nixpkgs.nixlore.dev>
References: <555163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555163#issuecomment-5376664499
X-GitHub-Login: pablodz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as a duplicate of #519796.

That PR carries the identical diff (`version` plus the three source hashes) and @delafthi did the original work on it back in May, so there is no reason for a second PR to compete with it. I only opened this one because #519796 had been in draft since 2026-05-13; that was the wrong way to go about it, and a comment on the existing PR would have been the right one.

The verification in the comment above stays here for reference, and applies just as well to #519796 since the diff is byte-identical:

- The `bun build --compile` regression that held #519796 ([oven-sh/bun#31023](https://github.com/oven-sh/bun/issues/31023)) is fixed upstream in [oven-sh/bun#31024](https://github.com/oven-sh/bun/pull/31024), merged 2026-07-29 and shipped in 1.4.0.
- `nixpkgs-review` on `x86_64-linux`: 28 packages built, 1 failed. The four that failed the May review — `opencode`, `filen-cli`, `gitlab-duo`, `ghui` — now build and run.
- The one failure, `kilo`, fails identically on master with bun 1.3.13 (`/usr/bin/env: bad interpreter` on its vendored `node_modules/.bin/vite`), so it is pre-existing and looks like a missing `patchShebangs`.
- 15 binaries were executed from their store paths, and `convertx` was actually served (`302 → /setup`, then `200`).

Known gaps, stated plainly: 9 packages were skipped rather than built (the `electron-unwrapped` consumers, the heavy Rust/.NET ones, and `anytype`, whose FOD is broken on master independently of this — see #549854), and only `x86_64-linux` was covered. `aarch64-linux` and `aarch64-darwin` remain untested.

Sorry for the noise, and for the disclosure mistakes on the initial submission. Thanks @niklaskorz for pointing me at the policy.

*Disclosure, per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this comment was drafted with Claude Code (claude-opus-5) at my direction.*
