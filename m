From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim-full: fix wayland support without a GUI
Date: Thu, 08 Oct 2026 21:40:09 +0000
Message-ID: <571887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571887
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `guiSupport = "no"` and `waylandSupport = true`, `vim-full` is built without Wayland clipboard support: configure prints `checking for wayland... no` and the result has `-wayland -wayland_clipboard`. The default GTK 3 build does get `+wayland_clipboard`, so this only shows up without a GUI.

This adds `wayland` to `buildInputs` when `waylandSupport` is set. It also passes `--with-wayland` / `--without-wayland` instead of `--enable-wayland`, which configure reports as an unrecognized option, so `waylandSupport = false` now really turns it off.

Tested on x86_64-linux, building from this branch:

| variant | `vim --version` |
| --- | --- |
| `guiSupport = "no"`, `waylandSupport = true` | `+wayland +wayland_clipboard` (was `-wayland -wayland_clipboard`) |
| `guiSupport = "no"`, `waylandSupport = false` | `-wayland -wayland_clipboard` |
| default (`gtk3`) | `+wayland +wayland_clipboard +X11`, same as before |

With the no-GUI build I checked by hand under sway that `v:clipmethod` is `wayland` and that `"+y` / `"+p` exchange text with `wl-copy` / `wl-paste`. I did not build the `gtk3` + `waylandSupport = false` combination.

I used Claude Code (claude-opus-5-5) to find the cause, prepare the change, run the builds and write this description; I reviewed the diff and tested the clipboard myself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571887
base-commit: 0271e501710a407761f7a2b84900691ac343afcc
