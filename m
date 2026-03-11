From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Wed, 11 Mar 2026 10:50:35 +0000
Message-ID: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix terminal corruption caused by the background `journalctl` process spawned in `_run_action_with_systemd`. Regression from #463029.

- Redirect `stdin` to `DEVNULL` in `run_wrapper_bg` — the background process doesn't need terminal input.
- Call `journalctl.wait()` after `terminate()` to let it clean up before the parent continues.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498801
base-commit: eef2c71fad3877ff4848944ee65d49695b06a449
