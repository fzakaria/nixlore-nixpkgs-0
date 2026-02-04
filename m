From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MakeMKV: does not launch with application icon
Date: Wed, 04 Feb 2026 10:27:29 +0000
Message-ID: <481571.c3846593247@nixpkgs.nixlore.dev>
In-Reply-To: <481571@nixpkgs.nixlore.dev>
References: <481571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481571#issuecomment-3846593247
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation. I'm currently looking into it further on my end. I found [this Gnome extension](https://github.com/ickyicky/window-calls) to query window info, and found that it produced this output when I query window details

1. Install and activate extension (no need to add to nix config if you're ok with it being removed on the next rebuild)
2. `gdbus call --session --dest org.gnome.Shell --object-path /org/gnome/Shell/Extensions/Windows --method org.gnome.Shell.Extensions.Windows.List`

Here is the info for MakeMKV:
```json
  {
    "in_current_workspace": true,
    "workspace": 0,
    "wm_class": null,
    "wm_class_instance": null,
    "title": "MakeMKV BETA",
    "pid": 35713,
    "id": 1341986106,
    "frame_type": 0,
    "window_type": 0,
    "focus": false
  },
```
For contrast, this is what it produces for a Wayland application (Ghostty):
```json
  {
    "in_current_workspace": true,
    "workspace": 0,
    "wm_class": "com.mitchellh.ghostty",
    "wm_class_instance": "com.mitchellh.ghostty",
    "title": "gdbus call --session --dest org.gnome.Shell --object-path /org/gnome/Shell/Extensions/Windows --method org.gnome.Shell.Extensions.Windows.List",
    "pid": 35761,
    "id": 1341986107,
    "frame_type": 0,
    "window_type": 0,
    "focus": true
  }
```
And what it produces for an X-Wayland application (TigerVNC Viewer, the most ancient graphical program I have on my system):
```json
  {
    "in_current_workspace": true,
    "workspace": 0,
    "wm_class": "Vncviewer",
    "wm_class_instance": "vncviewer",
    "title": "VNC viewer: Connection details",
    "pid": 40056,
    "id": 1341986111,
    "frame_type": 0,
    "window_type": 0,
    "focus": false
  },
```
As can be seen, `wm_class` is set for all except for MakeMKV. After I post this, I'll reboot into Fedora to check there.

I also tried using `xprop` to query what XWayland knew about the window. Annoyingly, it seems to use different window IDs to Wayland, so I had to figure out the active window by running `sleep 3; xprop -root` and then quickly switching to MakeMKV.

Here's what I got:
```
_NET_WM_USER_TIME_WINDOW(WINDOW): window id # 0xa00010
_NET_FRAME_EXTENTS(CARDINAL) = 0, 0, 37, 0
_GTK_EDGE_CONSTRAINTS(CARDINAL) = 170
WM_STATE(WM_STATE):
                window state: Normal
                icon window: 0x0
_NET_WM_DESKTOP(CARDINAL) = 4294967295
_MUTTER_NEEDS_FRAME(CARDINAL) = 1
_NET_WM_ALLOWED_ACTIONS(ATOM) = _NET_WM_ACTION_MOVE, _NET_WM_ACTION_RESIZE, _NET_WM_ACTION_FULLSCREEN, _NET_WM_ACTION_MINIMIZE, _NET_WM_ACTION_MAXIMIZE_HORZ, _NET_WM_ACTION_MAXIMIZE_VERT, _NET_WM_ACTION_CHANGE_DESKTOP, _NET_WM_ACTION_CLOSE, _NET_WM_ACTION_ABOVE, _NET_WM_ACTION_BELOW
_NET_WM_STATE(ATOM) =
_NET_WM_ICON(CARDINAL) =
_NET_WM_ICON_NAME(UTF8_STRING) =
XdndAware(ATOM) = BITMAP
WM_NAME(STRING) = "MakeMKV BETA"
_NET_WM_NAME(UTF8_STRING) = "MakeMKV BETA"
_MOTIF_WM_HINTS(_MOTIF_WM_HINTS) = 0x3, 0x3e, 0x7e, 0x0, 0x0
_NET_WM_WINDOW_TYPE(ATOM) = _NET_WM_WINDOW_TYPE_NORMAL
_XEMBED_INFO(_XEMBED_INFO) = 0x0, 0x1
WM_CLIENT_LEADER(WINDOW): window id # 0xa00008
WM_HINTS(WM_HINTS):
                Client accepts input or input focus: True
                Initial state is Normal State.
                window id # of group leader: 0xa00008
WM_CLIENT_MACHINE(STRING) = "kronk"
_NET_WM_PID(CARDINAL) = 35713
_NET_WM_SYNC_REQUEST_COUNTER(CARDINAL) = 10485767
WM_PROTOCOLS(ATOM): protocols  WM_DELETE_WINDOW, WM_TAKE_FOCUS, _NET_WM_PING, _NET_WM_SYNC_REQUEST
WM_NORMAL_HINTS(WM_SIZE_HINTS):
                user specified location: 2560, 231
                user specified size: 1920 by 1043
                program specified minimum size: 544 by 631
                window gravity: Static
```
Notably, `_NET_WM_ICON` is not set.

For comparison, this is what it had to say about TigerVNC:
```
              ⏎
_NET_FRAME_EXTENTS(CARDINAL) = 0, 0, 37, 0
_GTK_EDGE_CONSTRAINTS(CARDINAL) = 170
_NET_WM_STATE(ATOM) =
WM_STATE(WM_STATE):
                window state: Normal
                icon window: 0x0
_NET_WM_DESKTOP(CARDINAL) = 4294967295
_MUTTER_NEEDS_FRAME(CARDINAL) = 1
_NET_WM_ALLOWED_ACTIONS(ATOM) = _NET_WM_ACTION_MOVE, _NET_WM_ACTION_MINIMIZE, _NET_WM_ACTION_CHANGE_DESKTOP, _NET_WM_ACTION_CLOSE, _NET_WM_ACTION_ABOVE, _NET_WM_ACTION_BELOW
_NET_WM_ICON(CARDINAL) =        ### Literal print-outs of the icon into my terminal (see screenshots)
WM_HINTS(WM_HINTS):
                Client accepts input or input focus: True
XdndAware(ATOM) = ATOM
WM_CLASS(STRING) = "vncviewer", "Vncviewer"
_MOTIF_WM_HINTS(_MOTIF_WM_HINTS) = 0x1, 0x13, 0x1, 0x0, 0x0
WM_NORMAL_HINTS(WM_SIZE_HINTS):
                program specified minimum size: 450 by 146
                program specified maximum size: 450 by 146
                window gravity: Static
WM_PROTOCOLS(ATOM): protocols  WM_DELETE_WINDOW
WM_ICON_NAME(STRING) = "VNC viewer: Connection details"
_NET_WM_ICON_NAME(UTF8_STRING) = "VNC viewer: Connection details"
WM_NAME(STRING) = "VNC viewer: Connection details"
_NET_WM_NAME(UTF8_STRING) = "VNC viewer: Connection details"
_NET_WM_PID(CARDINAL) = 43517
WM_LOCALE_NAME(STRING) = "en_AU.UTF-8"
WM_CLIENT_MACHINE(STRING) = "kronk"
```
https://github.com/user-attachments/assets/03b9a9ce-ee52-4f59-9052-13754f7f9c5e

Not sure what you make of this, but I am curious if you think this could have something to do with the NixOS build process when the process is wrapped...
