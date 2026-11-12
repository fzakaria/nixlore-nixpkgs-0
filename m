From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] yosys: 0.70 -> 0.71
Date: Thu, 12 Nov 2026 20:15:31 +0000
Message-ID: <587356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587356
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates yosys to 0.71 together with the `yosys-ghdl` fix it needs, replacing #587223.

- `yosys: 0.70 -> 0.71`: r-ryantm's commit from #587223, unchanged. Changelog: https://github.com/YosysHQ/yosys/releases/tag/v0.71
- `yosys-ghdl: fix build with yosys 0.71`: yosys 0.71 switched to interned `IdString`s, so the plugin no longer compiles (`RTLIL::id2cstr` is gone, ids can't be built from a `std::string` anymore, ...). Upstream already adapted (ghdl/ghdl-yosys-plugin@6a14589, ghdl/ghdl-yosys-plugin@cc0b1e8), but only on top of changes that expect a libghdl newer than our GHDL 6.0.0. So this backports those API changes onto the pinned revision as a local patch.

The other failures from #587223 are already fixed on master (#587357 `yosys-bluespec`, #587358 `cynthion`).

Tested on x86_64-linux: `yosys`, `yosys-ghdl`, `yosys-bluespec`, `cynthion`, `python313Packages.cynthion` build. With `yosys-ghdl` I synthesized a small VHDL design through the plugin; module import, attributes and memory inference work.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587356
base-commit: 5bf3cca61c3b49a08115a7ce2624f5b34bcfb224
