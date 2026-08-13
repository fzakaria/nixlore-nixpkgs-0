From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: add RestartSec
Date: Thu, 13 Aug 2026 12:35:30 +0000
Message-ID: <534020.c5280478693@nixpkgs.nixlore.dev>
In-Reply-To: <534020@nixpkgs.nixlore.dev>
References: <534020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534020#issuecomment-5280478693
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In an ideal world we could bind to the serial device unit, but how to arrive from
> 
> ```
> /dev/serial/by-id/usb-Silicon_Labs_slae.sh_cc2652rb_stick_-_slaesh_s_iot_stuff_00_12_4B_00_21_CB_FD_AC-if00-port0
> ```
> 
> at
> 
> ```
>   sys-devices-pci0000:00-0000:00:01.2-0000:20:00.0-0000:21:08.0-0000:2a:00.3-usb3-3\x2d1-3\x2d1:1.0-ttyUSB0-tty-ttyUSB0.device            loaded active     plugged   CP210x UART Bridge
> ```
> 
> seems like a hard problem at eval time.

Again, zigbee2mqtt can also (fail to) talk to networked devices, not just serials. So it's not possible to express the dependency graph, we need to rely on some restarting behaviour.

(Independent of the discussion on how to configure restarts)
