From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/switch: can't switch system using root account after #442756
Date: Tue, 30 Sep 2025 10:52:01 +0000
Message-ID: <447360.c3351348211@nixpkgs.nixlore.dev>
In-Reply-To: <447360@nixpkgs.nixlore.dev>
References: <447360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447360#issuecomment-3351348211
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also happens when calling `/nix/var....bin/switch-to-configuration switch` (on the VPS)
```
Sep 30 10:46:07 kharon systemd[1]: Reload requested from client PID 276863 ('.switch-to-conf') (unit session-204.scope)...
Sep 30 10:46:07 kharon systemd[1]: Reloading...
Sep 30 10:46:07 kharon systemd-timesyncd[411]: Contacted time server 185.45.112.121:123 (3.nixos.pool.ntp.org).
Sep 30 10:46:08 kharon systemd[1]: Reloading finished in 632 ms.
Sep 30 10:46:08 kharon systemd[276793]: Created slice User Core Session Slice.
Sep 30 10:46:08 kharon systemd[276793]: Starting D-Bus User Message Bus...
Sep 30 10:46:08 kharon systemd[276793]: Started D-Bus User Message Bus.
Sep 30 10:46:08 kharon dbus-daemon[276952]: [session uid=0 pid=276952] Successfully activated service 'org.freedesktop.systemd1'
Sep 30 10:46:08 kharon systemd[276793]: Reexecution requested from client PID 276951 ('switch-to-confi')...
Sep 30 10:46:08 kharon systemd[276793]: Reexecuting.
Sep 30 10:46:09 kharon systemd[1]: Stopped target Reactivate sysinit units.
Sep 30 10:46:09 kharon systemd[1]: Stopping Reactivate sysinit units...
Sep 30 10:46:09 kharon systemd[1]: Reached target Reactivate sysinit units.
Sep 30 10:46:09 kharon systemd[1]: Reloading D-Bus System Message Bus...
Sep 30 10:46:09 kharon dbus-daemon[624]: [system] Reloaded configuration
Sep 30 10:46:09 kharon dbus-send[276958]: method return time=1759229169.230200 sender=org.freedesktop.DBus -> destination=:1.603 serial=3 reply_serial=2
Sep 30 10:46:09 kharon dbus-daemon[624]: [system] Reloaded configuration
Sep 30 10:46:09 kharon systemd[1]: Reloaded D-Bus System Message Bus.
```
as far as i can see there is only 1 reexecution happening, but there are multiple reloads requested
