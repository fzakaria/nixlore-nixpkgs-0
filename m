From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccmeter: init at 2.0.0
Date: Thu, 30 Jul 2026 07:58:12 +0000
Message-ID: <507227.c5128172382@nixpkgs.nixlore.dev>
In-Reply-To: <507227@nixpkgs.nixlore.dev>
References: <507227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507227#issuecomment-5128172382
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

force-pushed: bumped to the current upstream release and squashed to a single `init` commit.

- **1.2.0 -> 2.0.0** ([upstream release](https://github.com/hmenzagh/CCMeter/releases/tag/v2.0.0), 2026-04-13) - headline addition is the rate-limit tracking view
- `Assisted-by:` trailer added per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)

One thing that needed handling: **two of upstream's tests fail on any machine building this more than 30 days after release.** `detects_rate_limit_hit` and `deduplicates_same_minute` write fixtures with hardcoded `2026-04-01` timestamps, but `discover_rate_limit_hits()` retains only hits newer than 30 days:
```rust
// Only keep hits from the last 30 days
let cutoff = Utc::now() - chrono::Duration::days(30);
deduped.retain(|(h, _)| h.timestamp >= cutoff);
```
So they passed at release and fail permanently now - the sibling test that asserts an *empty* result still passes, which is the giveaway. Skipped both via `checkFlags` with a comment pointing at the cause; the remaining 49 tests pass. Happy to drop the skips if you'd rather carry a patch that injects a relative timestamp instead.

Built and the binary runs (`nix-build -A ccmeter`, x86_64-linux). `nixpkgs-review` was not re-run.

---

disclosure per the same policy: this comment was drafted with Claude Code (claude-opus-5).
