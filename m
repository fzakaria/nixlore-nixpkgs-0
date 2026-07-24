From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] throttled: 0.11 -> 0.12.2
Date: Fri, 24 Jul 2026 12:25:27 +0000
Message-ID: <545221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545221
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade throttled 0.11 -> 0.12.2 (release notes: [v0.12](https://github.com/erpalma/throttled/releases/tag/v0.12), [v0.12.1](https://github.com/erpalma/throttled/releases/tag/v0.12.1), [v0.12.2](https://github.com/erpalma/throttled/releases/tag/v0.12.2)).

Since 0.12.1 the daemon runs on [dbus-fast](https://github.com/Bluetooth-Devices/dbus-fast) instead of dbus-python + pygobject3, so the GLib/GObject wrapper machinery (gobject-introspection, wrapGAppsNoGuiHook) is dropped. 0.12.2 splits the version constant into `throttled_version.py`, imported by the daemon at startup, which must therefore be installed next to the script: a plain version+hash bump still builds and then crashes with ImportError when the service starts — which is why this supersedes #540564. versionCheckHook is added and catches exactly that class of breakage at build time.

Runtime-verified on a ThinkPad P53 (i7-9850H, Coffee Lake) through the `services.throttled` NixOS module: the daemon starts, detects the CPU, unlocks MSR writes and applies the configured undervolt/power limits.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`): `throttled.py --version`, plus the daemon runtime-tested on real hardware via the NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545221
base-commit: 64532b1b834ff62de514d71b5b76201a2b3a6b62
