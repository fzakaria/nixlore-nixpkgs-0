From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd/initrd: Sporadic boot issues with fsType="auto"
Date: Wed, 05 Aug 2026 14:38:23 +0000
Message-ID: <549440.c5193183164@nixpkgs.nixlore.dev>
In-Reply-To: <549440@nixpkgs.nixlore.dev>
References: <549440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549440#issuecomment-5193183164
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end the `mount` syscall uses `/proc/sys/kernel/modprobe`  to find the module.    I'm curious if there is some weird race condition where `boot.mount` happens earlier than

https://github.com/NixOS/nixpkgs/blob/3a368dabfc98456d9e8c83536936cf9aadefadd9/nixos/modules/system/boot/modprobe.nix#L92-L97


But activation script runs in the initrd `initrd-nixos-activation.service`  . Which is much earlier than when `boot.mount` would be mounted.


If `boot.mount` for some reason is pulled in in the initrd (I don't know why though) then there is a race condition perhaps.

But from your config you shared here that should not be the case
