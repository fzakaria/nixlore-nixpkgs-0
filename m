From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] element-desktop: set Electron window class
Date: Sun, 24 May 2026 04:47:12 +0000
Message-ID: <523537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523537
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Element Desktop's desktop item uses `StartupWMClass=Element`, but the nixpkgs Linux wrapper launches the system Electron binary without setting the window class. On Wayland this can leave panels/taskbars matching the running window as generic `electron`, which shows the Electron icon instead of Element's icon.

This passes `--class=Element` to Electron before the app path so the window class matches the desktop file.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] `nix build --no-link --print-out-paths --option cores 1 --option max-jobs 1 .#element-desktop`
  - [x] Inspected the generated wrapper and verified it includes `--class=Element` before `app.asar`.
  - [x] Inspected the generated desktop file and verified `StartupWMClass=Element`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523537
base-commit: d849bb215dcdf71bce3e686839ccdb4219e84b2f
