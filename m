From: "CedricLE-ROY" <CedricLE-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-dock: make Dbusmenu typelib available
Date: Wed, 04 Nov 2026 16:07:53 +0000
Message-ID: <582299.c6635566918@nixpkgs.nixlore.dev>
In-Reply-To: <582299@nixpkgs.nixlore.dev>
References: <582299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582299#issuecomment-6635566918
X-GitHub-Login: CedricLE-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I’m French and I’m writing this using deepl.com.

I came across the error in the journal while testing my NixOS configuration; it’s neither a feature I use nor a visual effect I had noticed. “Dock icon quicklists are reduced” was indeed too vague, so I checked what the visible effect actually is.

Dash to Dock uses Dbusmenu for dynamic quicklist entries that an application publishes through the Unity com.canonical.Unity.LauncherEntry D-Bus API. Without the typelib, haveDBusMenu() returns null, the property is ignored and the dynamic section of the icon menu stays empty. Static .desktop actions, count badges and progress bars are not affected.

I don’t know of any application that still publishes such quicklists, so I used a small script (written with Claude’s help) that publishes two entries and a count badge for Files (Nautilus) (below). The badge is a control: it shows up with or without the fix. Tested on GNOME 50 with Dash to Dock 105, same script and session:

without this change, the badge shows but the menu has no dynamic entries (and the journal has Failed to import DBusMenu, quicklists are not available):
https://github.com/user-attachments/assets/ab26a10b-37de-40d3-b4aa-3dd389f3baab
with it, “Dynamic item 1” and “Dynamic item 2” appear and are clickable:
https://github.com/user-attachments/assets/e59c2146-e442-42b8-9416-4fd327758796

To reproduce: run the script, then right-click Files in the dock. Do Not Disturb must be off when the session starts: with it on, Dash to Dock does not listen to the LauncherEntry API at all.

Thank you for your patience. These are my first contributions to any project, so I’m relying on Claude for help with this task, which I haven’t quite mastered yet :)

quicklist-demo.py
```python
#!/usr/bin/env python3
# Publishes a dynamic quicklist (and a count badge) for Files (Nautilus)
# through the Unity LauncherEntry D-Bus API, as libunity-based apps do.
import gi
gi.require_version("Dbusmenu", "0.4")
from gi.repository import Dbusmenu, Gio, GLib

APP_URI = "application://org.gnome.Nautilus.desktop"
MENU_PATH = "/org/example/QuicklistDemo/menu"

root = Dbusmenu.Menuitem.new()
for label in ("Dynamic item 1", "Dynamic item 2"):
    item = Dbusmenu.Menuitem.new()
    item.property_set(Dbusmenu.MENUITEM_PROP_LABEL, label)
    item.property_set_bool(Dbusmenu.MENUITEM_PROP_VISIBLE, True)
    item.connect("item-activated", lambda i, _t: print("activated:", i.property_get(Dbusmenu.MENUITEM_PROP_LABEL), flush=True))
    root.child_append(item)
server = Dbusmenu.Server.new(MENU_PATH)
server.set_root(root)

bus = Gio.bus_get_sync(Gio.BusType.SESSION)
def update():
    bus.emit_signal(None, "/org/example/QuicklistDemo", "com.canonical.Unity.LauncherEntry", "Update",
        GLib.Variant("(sa{sv})", (APP_URI, {
            "count": GLib.Variant("x", 3),
            "count-visible": GLib.Variant("b", True),
            "quicklist": GLib.Variant("s", MENU_PATH),
        })))
    return True
# Announce only once the menu is exported: the server registers on the bus
# when the main loop runs, and a client that asks too early gives up
# ("Object does not exist at path"). Then repeat, in case the dock restarts.
GLib.timeout_add_seconds(2, lambda: update() and GLib.timeout_add_seconds(5, update) and False)
print("Publishing; right-click Files in the dock.", flush=True)
GLib.MainLoop().run()
```
Run with `GI_TYPELIB_PATH` pointing to libdbusmenu's `lib/girepository-1.0` and a Python with PyGObject, e.g.:
```sh
dm=$(nix build --no-link --print-out-paths nixpkgs#libdbusmenu)
py=$(nix build --no-link --print-out-paths --impure --expr \
  '(builtins.getFlake "nixpkgs").legacyPackages.x86_64-linux.python3.withPackages (p: [ p.pygobject3 ])')
GI_TYPELIB_PATH=$dm/lib/girepository-1.0 $py/bin/python3 quicklist-demo.py
```
