From: "chr314" <chr314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Niri won't launch from login manager
Date: Fri, 08 Aug 2025 20:33:21 +0000
Message-ID: <430230.c3169220608@nixpkgs.nixlore.dev>
In-Reply-To: <430230@nixpkgs.nixlore.dev>
References: <430230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430230#issuecomment-3169220608
X-GitHub-Login: chr314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested it with gdm and cosmic greeter, same issue the displays turn off when i login

it works if i launch it from tty

its on a laptop with intel cpu and 1050 nvidia

kernel 6.15.8-zen1 on unstable channel

```
journalctl --user-unit=niri -b -1


Αυγ 08 23:10:19  systemd[8194]: Starting A scrollable-tiling Wayland compositor...
Αυγ 08 23:10:20  niri[8302]: 2025-08-08T20:10:20.128727Z  INFO niri: starting version 25.05.1 (unknown commit)
Αυγ 08 23:10:20  niri[8302]: 2025-08-08T20:10:20.173272Z DEBUG niri_config: loaded config from "/home/user/.config/niri/config.kdl"
Αυγ 08 23:10:20  niri[8302]: 2025-08-08T20:10:20.274636Z  INFO niri::backend::tty: using as the render node: "/dev/dri/renderD128"
Αυγ 08 23:10:20  niri[8302]: 2025-08-08T20:10:20.377470Z DEBUG niri::backend::tty: device added: 57856 "/dev/dri/card0"
Αυγ 08 23:10:20  niri[8302]: 2025-08-08T20:10:20.710502Z  WARN niri::backend::tty: error adding device: Unable to obtain a valid EGL Display.
Αυγ 08 23:10:20  niri[8302]: 2025-08-08T20:10:20.710526Z DEBUG niri::backend::tty: device added: 57857 "/dev/dri/card1"
Αυγ 08 23:10:20  niri[8302]: 2025-08-08T20:10:20.793609Z  WARN niri::backend::tty: error adding device: None of the following EGL extensions is supported by the underlying EGL implementation, at least one is required: ["EGL_EXT_device_query"]
Αυγ 08 23:10:20  niri[8302]: 2025-08-08T20:10:20.793643Z  INFO niri: listening on Wayland socket: wayland-1
Αυγ 08 23:10:20  niri[8302]: 2025-08-08T20:10:20.793650Z  INFO niri: IPC listening on: /run/user/1000/niri.wayland-1.8302.sock
Αυγ 08 23:10:20  systemd[8194]: Started A scrollable-tiling Wayland compositor.
Αυγ 08 23:10:23  niri[8302]: 2025-08-08T20:10:23.173714Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Αυγ 08 23:10:33  niri[8302]: 2025-08-08T20:10:33.007295Z DEBUG niri::backend::tty: pausing session
Αυγ 08 23:10:55  systemd[8194]: Stopping A scrollable-tiling Wayland compositor...
Αυγ 08 23:10:55  systemd[8194]: Stopped A scrollable-tiling Wayland compositor.
Αυγ 08 23:10:55  systemd[8194]: niri.service: Consumed 568ms CPU time, 132.2M memory peak.

```


logs few days ago when it was working

```
Ιουλ 29 20:16:25  systemd[8186]: Starting A scrollable-tiling Wayland compositor...
Ιουλ 29 20:16:25  niri[8296]: 2025-07-29T17:16:25.910097Z  INFO niri: starting version 25.05.1 (unknown commit)
Ιουλ 29 20:16:25  niri[8296]: 2025-07-29T17:16:25.954800Z DEBUG niri_config: loaded config from "/home/user/.config/niri/config.kdl"
Ιουλ 29 20:16:26  niri[8296]: 2025-07-29T17:16:26.043019Z  INFO niri::backend::tty: using as the render node: "/dev/dri/renderD128"
Ιουλ 29 20:16:26  niri[8296]: 2025-07-29T17:16:26.140772Z DEBUG niri::backend::tty: device added: 57856 "/dev/dri/card0"
Ιουλ 29 20:16:26  niri[8296]: 2025-07-29T17:16:26.478470Z DEBUG niri::backend::tty: this is the primary node
Ιουλ 29 20:16:26  niri[8296]: 2025-07-29T17:16:26.478485Z DEBUG niri::backend::tty: this is the primary render node
Ιουλ 29 20:16:26  niri[8296]: 2025-07-29T17:16:26.545221Z DEBUG niri::backend::tty: device changed: 57856
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.241268Z DEBUG niri::backend::tty: new connector: eDP-1 "Chimei Innolux Corporation 0x15E7 Unknown"
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.241307Z DEBUG niri::backend::tty: connecting connector: eDP-1
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.241339Z DEBUG niri::backend::tty: picking mode: Mode { name: "1920x1080", clock: 152840, size: (1920, 1080), hsync: (2000, 2054, 2250), vsync: (1086, 1094, 1132), hskew: 0, vscan: 0, vrefresh: 60, mode_type: ModeTypeFlags(PREFERRED | DRIVER)>
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.241412Z DEBUG niri::backend::tty: set max bpc to 8
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.246742Z DEBUG niri::niri: putting output eDP-1 at x=0 y=0
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.247185Z DEBUG niri::backend::tty: device added: 57857 "/dev/dri/card1"
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.286886Z DEBUG niri::backend::tty: device changed: 57857
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.334796Z DEBUG niri::backend::tty: new connector: HDMI-A-1 "Samsung Electric Company LC27G5xT HK7W701557"
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.334816Z DEBUG niri::backend::tty: connecting connector: HDMI-A-1
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.334839Z DEBUG niri::backend::tty: picking mode: Mode { name: "2560x1440", clock: 241500, size: (2560, 1440), hsync: (2608, 2640, 2720), vsync: (1443, 1448, 1481), hskew: 0, vscan: 0, vrefresh: 60, mode_type: ModeTypeFlags(PREFERRED) }
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.334880Z DEBUG niri::backend::tty: error setting max bpc: couldn't find max bpc property
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.433804Z DEBUG niri::niri: putting output HDMI-A-1 at x=1920 y=0
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.434215Z  INFO niri: listening on Wayland socket: wayland-1
Ιουλ 29 20:16:27  niri[8296]: 2025-07-29T17:16:27.434227Z  INFO niri: IPC listening on: /run/user/1000/niri.wayland-1.8296.sock
Ιουλ 29 20:16:27  systemd[8186]: Started A scrollable-tiling Wayland compositor.

```
