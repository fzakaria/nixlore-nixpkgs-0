From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: don't restart niri.service on switch
Date: Fri, 15 May 2026 10:37:41 +0000
Message-ID: <519740.c4459052212@nixpkgs.nixlore.dev>
In-Reply-To: <519740@nixpkgs.nixlore.dev>
References: <519740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519740#issuecomment-4459052212
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The two should be merged, which is what's happening on my system. The module is creating a drop-in that gets added to the service defined by the niri package:

On my system, before the PR, running `systemctl --user cat niri --no-pager` gives me this:

```
# /run/current-system/sw/share/systemd/user/niri.service -> /nix/store/9rxpiqxrwqagccjfn6rxl5yfiddd3cy1-niri-3819182/share/systemd/user/niri.service
[Unit]
Description=A scrollable-tiling Wayland compositor
BindsTo=graphical-session.target
Before=graphical-session.target
Wants=graphical-session-pre.target
After=graphical-session-pre.target

Wants=xdg-desktop-autostart.target
Before=xdg-desktop-autostart.target

[Service]
Slice=session.slice
Type=notify
ExecStart=/nix/store/9rxpiqxrwqagccjfn6rxl5yfiddd3cy1-niri-3819182/bin/niri --session
```

and after the PR the output from the same command becames:

```
# /etc/systemd/user/niri.service -> /nix/store/adnwz34crhvdbhd2k5zqrqrhxans9szw-unit-niri.service/niri.service
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/lh5ljhh7xn7p3yy8blh0kjk14kni0zb7-glibc-locales-2.42-61/lib/locale/locale-archive"
Environment="TZDIR=/nix/store/cxjmhdbpy3bk12jc6lwpmcvlas76a7zm-tzdata-2026a/share/zoneinfo"
X-RestartIfChanged=false
```
