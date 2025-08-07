From: "gauravjuvekar" <gauravjuvekar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/initrd: race condition between devices and systemd-modules-load
Date: Thu, 07 Aug 2025 04:43:24 +0000
Message-ID: <428775.c3162436072@nixpkgs.nixlore.dev>
In-Reply-To: <428775@nixpkgs.nixlore.dev>
References: <428775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428775#issuecomment-3162436072
X-GitHub-Login: gauravjuvekar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround is `boot.initrd.systemd.services."systemd-udevd".after = [ "systemd-modules-load.service" ]`

This does slow down boot noticeably. A better solution would be if we can patch the udev rules for LVM here to add this dependency. Each auto activation is spawned as an ad-hoc service via systemd-run, so it cannot directly be configured.

https://github.com/lvmteam/lvm2/blob/0e01a5d3ae1100a6641772ab295e0185d8d6a6b0/udev/69-dm-lvm.rules.in#L88

This workaround is good enough for me, I won't spend time mucking around with udev rules.
