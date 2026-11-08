From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: fix Qt plugin path lookup
Date: Sun, 08 Nov 2026 11:45:07 +0000
Message-ID: <584621.c6721070138@nixpkgs.nixlore.dev>
In-Reply-To: <584621@nixpkgs.nixlore.dev>
References: <584621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584621#issuecomment-6721070138
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @rachalaraj, that was quick :D

I re-ran the test against 32eda05cc on the same setup (Plasma 6.6.6 / Qt 6.11.2 from nixos-26.05, 1.99.55 on Qt 6.12.0, real KWin Wayland session, GPU enabled, temporary profile), and it works:

| Variant | `brave` closure | `brave-origin` closure | Starts? | Plasma theme plugin | Breeze |
|---|---|---|---|---|---|
| Unpatched (same tree) | 1690.5 MiB | 1651.3 MiB | No, SIGABRT | not reached | not reached |
| 32eda05cc, default | 1690.5 MiB | 1651.3 MiB | Yes | not loaded | session's 6.6.6 fails to load (non-fatal) |
| 32eda05cc, `plasmaSupport = true` | 2388.4 MiB | 2349.2 MiB | Yes | loads | bundled 6.8.2 loads |

Results were the same for `brave` and `brave-origin`. In every patched run, `libqwayland` and `libxdg-shell` came from `qtbase-6.12.0`. The default closure is unchanged from the unpatched build.

For both packages, a "Use QT" screenshot of `plasmaSupport = true` in headless sway with `--disable-gpu` is pixel-identical to the patch I tested earlier.

My tests are just short startup tests (12 seconds per run), so I haven't used the browser for any length of time with this.

Disclosure, per the automation/AI policy: I used Claude (Anthropic's Claude Opus 5.5, through Claude Code) to run these builds and tests and to draft this comment. I reviewed the results and the comment before posting.
