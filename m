From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetro-tui: init at 3.2.2
Date: Thu, 30 Jul 2026 07:58:13 +0000
Message-ID: <497257.c5128172549@nixpkgs.nixlore.dev>
In-Reply-To: <497257@nixpkgs.nixlore.dev>
References: <497257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497257#issuecomment-5128172549
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

force-pushed: bumped and squashed to a single `init` commit, plus a packaging simplification.

- **1.1.0 -> 3.2.2**, and the hand-vendored `Cargo.lock` is **gone**. v1.1.0 shipped no lockfile, which is why this PR carried one in-tree plus a `postPatch` to copy it in. Upstream ships `Cargo.lock` from v3.x, so the package is now plain `cargoHash` - one less file to maintain.
- `longDescription` refreshed: it claimed a "compile-time modding system" and a "Falling Tetromino Engine library" framing that upstream's README no longer uses.
- `Assisted-by:` trailer added per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)

**Why 3.2.2 and not the latest 3.6.2:** from 3.3.0 upstream pulls `falling-tetromino-engine` >= 9.0.0, which declares `rust-version = 1.95.0`. nixpkgs is on rustc 1.94.0, so 3.6.2 fails at `cargoBuildHook`:
```
error: rustc 1.94.0 is not supported by the following package:
  falling-tetromino-engine@12.0.0 requires rustc 1.95.0
```
3.2.2 is the newest tag whose engine (8.2.0) declares `rust-version = 1.85.0`. Straightforward bump to 3.6.x once rustc 1.95 is in nixpkgs.

Built and the binary runs (`tetro-tui 3.2.2`) on x86_64-linux. `nixpkgs-review` was not re-run.

---

disclosure per the same policy: this comment was drafted with Claude Code (claude-opus-5).
