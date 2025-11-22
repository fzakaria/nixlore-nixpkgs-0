From: "qezz" <qezz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/orca: Screen reader on by default on non-GNOME desktops, cannot be disabled
Date: Sat, 22 Nov 2025 10:02:09 +0000
Message-ID: <462935.c3566378061@nixpkgs.nixlore.dev>
In-Reply-To: <462935@nixpkgs.nixlore.dev>
References: <462935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462935#issuecomment-3566378061
X-GitHub-Login: qezz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the main problem was only happening after hibernation, and only in some apps, e.g. in Firefox and electron based apps I was locked into the screen reader mode (presumably those apps support screen readers out of the box). After a clean boot the problem goes away, but comes back after hibernation

A piece of logs after the hibernation wake

```
$ journalctl -b | grep -Ei "screen|orca|accessibility"

Nov 21 23:50:59 nixos at-spi-bus-launcher[71946]: dbus-daemon[71946]: Activating service name='org.a11y.atspi.Registry' requested by ':1.1' (uid=1000 pid=27225 comm="orca                                             ")

(next wake)

Nov 22 10:30:24 nixos orca[27225]: Fatal Python error: Aborted
Nov 22 10:30:24 nixos systemd[3396]: orca.service: Watchdog timeout (limit 6s)!
Nov 22 10:30:24 nixos systemd[3396]: orca.service: Killing process 27225 (orca) with signal SIGABRT.
Nov 22 10:30:25 nixos orca[27225]: Extension modules: setproctitle._setproctitle, gi._gi, cairo._cairo, gi._gi_cairo, brlapi, gi.overrides._gi_gst, psutil._psutil_linux (total: 7)
Nov 22 10:30:25 nixos systemd-coredump[85171]: Process 27225 (orca) of user 1000 terminated abnormally with signal 6/ABRT, processing...
Nov 22 10:30:25 nixos systemd-coredump[85183]: Process 27225 (orca) of user 1000 dumped core.

...

Nov 22 10:30:25 nixos systemd[3396]: orca.service: Main process exited, code=dumped, status=6/ABRT
Nov 22 10:30:25 nixos systemd[3396]: orca.service: Failed with result 'watchdog'.
Nov 22 10:30:25 nixos systemd[3396]: orca.service: Consumed 1min 59.772s CPU time, 88.3M memory peak, 48.9M memory swap peak.
Nov 22 10:30:25 nixos systemd[3396]: orca.service: Scheduled restart job, restart counter is at 2.
Nov 22 10:30:25 nixos systemd[3396]: Starting Orca Screen Reader...
Nov 22 10:30:27 nixos systemd[3396]: Started Orca Screen Reader.
```

So it feels like a bug in orca.

`pkill orca` helps as a temporary workaround

(system: wayland niri)
