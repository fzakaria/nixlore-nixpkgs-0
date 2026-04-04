From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: completely remove systemd-udev-settle.service
Date: Sat, 04 Apr 2026 09:49:39 +0000
Message-ID: <504510.c4186858555@nixpkgs.nixlore.dev>
In-Reply-To: <504510@nixpkgs.nixlore.dev>
References: <504510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504510#issuecomment-4186858555
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, that doesn't mean it's not possible to properly specify the hardware dependencies. The [scripted networking backed](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/network-interfaces-scripted.nix?rgh-link-date=2026-03-29T08%3A20%3A59Z#L347), which does a very similar job, can handle asynchonous hardware just fine: it just specifies the devices it needs like this Wants=sys-subsystem-net-devices-eth0.device.

I've researched a bit and systemd realy only supports depending on device names and pci addresses. IfState sadly uses permanent mac addresses or pci addresses for device identification. Names are not stable nor deterministic and even get changed by IfState itself. So it probably would break with a second execution of IfState.

Are there any plans to force a removal of the proposed workaround?
