From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: don't restart niri.service on switch
Date: Fri, 15 May 2026 06:12:50 +0000
Message-ID: <519740.c4457387357@nixpkgs.nixlore.dev>
In-Reply-To: <519740@nixpkgs.nixlore.dev>
References: <519740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519740#issuecomment-4457387357
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two should be merged, which is what's happening on my system. The module is creating a drop-in that gets added to the service defined by the niri package: 

```
$ systemctl --user cat niri --no-pager
# /etc/systemd/user/niri.service -> /nix/store/fysszlyyxx0rbs28asa52w5pidbvisyw-niri-26.04/share/systemd/user/niri.service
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
ExecStart=/nix/store/fysszlyyxx0rbs28asa52w5pidbvisyw-niri-26.04/bin/niri --session

# /nix/store/5myb9d2pfkbcamz73d33cx0j6nnyh5bq-user-units/niri.service.d/overrides.conf -> /nix/store/qbsrpaj7f8rypnd052k3hcqp3lpi60lk-unit-niri.service/niri.service
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/rq8yk29ac4sarsr7gx4l0c6s3a6dkh39-glibc-locales-2.42-61/lib/locale/locale-archive"
Environment="TZDIR=/nix/store/cxjmhdbpy3bk12jc6lwpmcvlas76a7zm-tzdata-2026a/share/zoneinfo"
X-RestartIfChanged=false
```
