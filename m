From: "hishpeck" <hishpeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lycheeslicer: 7.6.6 -> 8.0.3
Date: Thu, 08 Oct 2026 16:40:42 +0000
Message-ID: <571796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571796
X-GitHub-Login: hishpeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bumps `lycheeslicer` to `8.0.3`.
- Upstream did a major rewrite for 8.0 (new native Vulkan-based
  rendering engine + CEF, replacing the old shell) and changed the release
  asset filename to include a GLIBC ABI tag
  (`LycheeSlicer-8.0.3-x86_64.GLIB-235.AppImage`), so the `fetchurl` URL
  template needed updating, not just the version string.
- Adds a small `LD_PRELOAD` shim (`preload.c`) to make OAuth login and
  licensing work inside the FHS environment:
  - **URL handler:** LycheeSlicer generates
    `~/.local/share/applications/lycheeslicer-url-handler.desktop` from
    `/proc/self/exe`, which inside the FHS env points at the raw unwrapped
    store path that can't run on the host. The shim makes it write
    `Exec=lycheeslicer %u` instead. The override only applies inside
    binaries from `opt/Lychee/`, so child processes like the web browser
    launched by `xdg-open` aren't affected (Chrome resolves
    `chrome_crashpad_handler` via `/proc/self/exe` and aborts otherwise).
  - **License check:** the license check needs a machine UUID, which
    LycheeSlicer only reads from `/var/lib/dbus/machine-id` (the DMI
    fallbacks are root-only). NixOS only has `/etc/machine-id`, and bwrap
    can't create the path because the host `/var` is bind-mounted, so the
    shim redirects that read to `/etc/machine-id`. Without this, login
    hangs on "Checking licenses".
- Desktop entry: adds an icon, extra MIME types and categories, and
  aliases for the desktop file names upstream uses.
- Supersedes #566053 (bot-filed `7.6.6 -> 7.6.7`, superseded by this larger jump).

## Testing done
Given it's `license = lib.licenses.unfree`, this isn't Hydra-built/cached, so:
- `NIXPKGS_ALLOW_UNFREE=1 nix build .#lycheeslicer --impure` succeeds; the
  AppImage is still type 2, so `appimageTools.wrapType2` continues to work
  unchanged.
- Launched on AMD RX 9070 XT (RADV) and Intel Lunar Lake (Mesa 26.2.4):
  no missing shared-library errors, Vulkan device initializes, and all
  CEF web views load. No changes to `extraPkgs` were needed beyond the shim.
- Full login flow on NixOS (COSMIC, Chrome as default browser): browser
  opens for login, the `lycheeslicer://` callback is forwarded to the
  running instance, the license is verified for a Plus account, and the app finishes
  starting.
- Loading a model, running auto-supports, slicing all works correctly.

###### Maintainer pings
cc @Tarinaky @ZachDavies

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571796
base-commit: 954d78e236f59840f946ecbe8139208b14e3a4de
