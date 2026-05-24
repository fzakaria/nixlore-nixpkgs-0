From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] heroic: set Electron window class
Date: Sun, 24 May 2026 04:32:55 +0000
Message-ID: <523536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523536
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heroic's desktop file uses `StartupWMClass=heroic`, but the nixpkgs wrapper launches the system Electron binary without setting the window class. On Wayland this can leave panels/taskbars matching the running window as generic `electron`, which shows the Electron icon instead of Heroic's icon.

This passes `--class=heroic` to Electron so the window class matches the desktop file.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] `nix build .#heroic`
  - [x] Inspected the generated wrapper and verified it includes `--class=heroic`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523536
base-commit: d849bb215dcdf71bce3e686839ccdb4219e84b2f
