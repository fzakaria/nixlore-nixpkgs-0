From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: completely remove systemd-udev-settle.service
Date: Sun, 29 Mar 2026 08:20:59 +0000
Message-ID: <504510.c4149687678@nixpkgs.nixlore.dev>
In-Reply-To: <504510@nixpkgs.nixlore.dev>
References: <504510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504510#issuecomment-4149687678
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ifstate is not a daemon and therefore is not able to handle late device initialization

Well, that doesn't mean it's not possible to properly specify the hardware dependencies. The [scripted networking backed](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/network-interfaces-scripted.nix#L347), which does a very similar job, can handle asynchonous hardware just fine: it just specifies the devices it needs like this `Wants=sys-subsystem-net-devices-eth0.device`.
