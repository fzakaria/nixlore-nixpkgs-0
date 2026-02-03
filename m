From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MakeMKV: does not launch with application icon
Date: Tue, 03 Feb 2026 17:43:48 +0000
Message-ID: <481571.c3842728635@nixpkgs.nixlore.dev>
In-Reply-To: <481571@nixpkgs.nixlore.dev>
References: <481571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481571#issuecomment-3842728635
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not super familiar with GNOME behavior, so I haven't been able to figure this out. So far here's how I understand the icon problem:

- On X11, applications can provide per-window icons. These go through the ICCCM, via the `_NET_WM_ICON` property. MakeMKV, when running under XWayland, sets a few properties, including `WM_NAME` and `_NET_WM_ICON` but _not_ `WM_CLASS`. Everything I've read suggests GNOME on Wayland still supports using the icon from `_NET_WM_ICON`, so it is not clear why the icon is not showing up when using XWayland. GNOME prefers pulling the icon using the application/desktop file instead, which would use `WM_CLASS`. Unfortunately, `WM_CLASS` is not set.

- On Wayland, applications are generally expected to provide an `app_id` with xdg-shell corresponding to a desktop file, which points to an icon; essentially equivalent to `WM_CLASS`. With `WAYLAND_DEBUG=client` I can see that it _is_ setting the `app_id` to `makemkv` which matches the .desktop filename, so the icon works. Makes sense.

As for the decorations, here's how I understand it:

- On X11, if you don't set `_MOTIF_WM_HINTS` to 0, most WMs will put window decorations around your window. GNOME's XWayland xwm is still taking care of this, so it still works.

- On Wayland, you don't get window decorations from the server by default. The "XDG decoration" protocol can be used to opt-in to getting server side window decorations, but GNOME is one of the few holdouts still refusing to support this. Qt doesn't support libdecor, so in order to get Adwaita-style decorations, you need qadwaitadecorations. Since MakeMKV is a Qt 5 application, you'd want the `qt5ShadowsSupport` option as well, for things to look right. Honestly, I have no idea how Qt decides when to load qadwaitadecorations, I guess it is some kind of plugin.

The situation would probably be better if MakeMKV was updated to Qt 6 and the `WM_CLASS` was set appropriately. That said, I honestly am not 100% sure what's wrong here. If you have `qadwaitadecorations` installed, I think the decorations should show up right, and I don't see why the icon should be missing under XWayland even ignoring the seemingly missing `WM_CLASS`.

But honestly, I can't make heads or tails of this so far. Seems like it should be working...
