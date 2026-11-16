From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.lln-libparse: 0-unstable-2025-08-30 -> 0-unstable-2026-11-03
Date: Mon, 16 Nov 2026 12:39:45 +0000
Message-ID: <588993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588993
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `lln-libparse` to the version based on yosys 0.70 and relaxes `librelane`'s pin on it, replacing #587526.

- `python3Packages.lln-libparse: 0-unstable-2025-08-30 -> 0-unstable-2026-11-03`: r-ryantm's commit from #587526, unchanged.
- `librelane: relax lln-libparse dependency`: librelane 3.0.17 pins `lln-libparse==0.56.*`, but lln-libparse versions follow the bundled yosys and the update reports 0.70.0, so `librelane` failed its runtime dependency check (see the review in #587526). The Python API librelane uses (`LibertyParser`, `LibertyAst`) is unchanged upstream, apart from formatting.

Tested on x86_64-linux: `librelane` and `python313Packages.lln-libparse` build; parsing a Liberty file with `LibertyParser` the way librelane does works.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588993
base-commit: e5b3bf8bb8544f9d4714eb3c393c6b519023795f
