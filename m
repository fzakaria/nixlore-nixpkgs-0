From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.cynthion: retry nextpnr seeds on timing failure
Date: Thu, 12 Nov 2026 20:15:51 +0000
Message-ID: <587358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587358
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the yosys 0.70 -> 0.71 update in #587223, `cynthion` fails to build: yosys 0.71 produces a slightly different netlist, and with the pinned nextpnr seed 0 two bitstreams just miss timing:

- `CynthionPlatformRev1D0/facedancer`: `usb_clk` 59.27 MHz (needs 60 MHz)
- `CynthionPlatformRev1D2/analyzer`: `adv.clk` 115.67 MHz (needs 120 MHz)

Instead of a single seed, `build_gateware.py` now tries a fixed list of seeds and keeps the first one that meets timing. Builds stay deterministic, and we never ship a bitstream that fails timing (no `--timing-allow-fail`, since these get flashed onto hardware).

With yosys 0.70 every bitstream still passes at seed 0. With 0.71, `Rev1D0/facedancer` passes at seed 1 and `Rev1D2/analyzer` at seed 2; all others still use seed 0.

Tested: builds on master (yosys 0.70) and on top of #587223 (yosys 0.71).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587358
base-commit: 1b6015269e528ab7393f2056a9557debe9b79495
