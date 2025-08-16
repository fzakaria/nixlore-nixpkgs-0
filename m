From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Sat, 16 Aug 2025 20:59:33 +0000
Message-ID: <430883.c3193904668@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3193904668
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
  systemctl status systemd-vconsole-setup.service
● systemd-vconsole-setup.service - Virtual Console Setup
     Loaded: loaded (/etc/systemd/system/systemd-vconsole-setup.service; linked; preset: ignored)
    Drop-In: /nix/store/wkn6i2x196z0ra4al787xq6wv73k4sl1-system-units/systemd-vconsole-setup.service.d
             └─overrides.conf
     Active: active (exited) since Sun 2025-08-17 02:25:04 IST; 1min 59s ago
 Invocation: 9eac309f0a3b4b8d8a7a9e58df593f83
       Docs: man:systemd-vconsole-setup.service(8)
             man:vconsole.conf(5)
    Process: 1133 ExecStart=/nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/lib/systemd/systemd-vconsole-setup (code=ex>
   Main PID: 1133 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 113.4M read, 0B written
   Mem peak: 9.1M
        CPU: 111ms

Aug 17 02:25:04 Ainz-NIX systemd[1]: Starting Virtual Console Setup...
Aug 17 02:25:04 Ainz-NIX systemd[1]: Finished Virtual Console Setup.

❯  cat /etc/systemd/system/systemd-vconsole-setup.service                                        
#  SPDX-License-Identifier: LGPL-2.1-or-later
#
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

[Unit]
Description=Virtual Console Setup
Documentation=man:systemd-vconsole-setup.service(8) man:vconsole.conf(5)

ConditionPathExists=/dev/tty0

DefaultDependencies=no
Before=sysinit.target
Before=initrd-switch-root.target shutdown.target

# This unit will be restarted by udev whenever a new vtcon device appears or is
# triggered. Usually that happens just a handful of times during boot, but some
# systems may have hundreds or thousands of serial consoles connected, so let's
# just disable the limit altogether.
StartLimitIntervalSec=0

[Service]
Type=oneshot
# This service will be restarted by udev whenever a new vtcon device appears.
# If the previous instance is still running, it shall be interrupted without
# error.
SuccessExitStatus=SIGTERM
RemainAfterExit=yes

ExecStart=/nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/lib/systemd/systemd-vconsole-setup

ImportCredential=vconsole.*
```

Looks like it works now for some reason...
