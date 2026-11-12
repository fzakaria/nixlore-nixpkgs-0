From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yosys-bluespec: fix build with yosys 0.71
Date: Thu, 12 Nov 2026 20:15:47 +0000
Message-ID: <587357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587357
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The yosys 0.70 -> 0.71 update in #587223 breaks `yosys-bluespec`: module, cell and cell type names are now wrapped ids without `c_str()`.

This pulls in the fix I sent upstream (thoughtpolice/yosys-bluespec#14). It uses `str().c_str()`, which works with both yosys 0.70 and 0.71, so this can go in before #587223.

Tested: builds and passes the plugin's test (`t/test.yosys`) with yosys 0.70 (master) and 0.71.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587357
base-commit: 1b6015269e528ab7393f2056a9557debe9b79495
