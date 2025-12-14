From: "clotodex" <clotodex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Failed to install bootloader if /boot/loader/random-seed does not exist
Date: Sun, 14 Dec 2025 12:36:08 +0000
Message-ID: <461676.c3650890561@nixpkgs.nixlore.dev>
In-Reply-To: <461676@nixpkgs.nixlore.dev>
References: <461676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461676#issuecomment-3650890561
X-GitHub-Login: clotodex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fully reproducible for me now:
- reboot
- nixos-rebuild switch to new versions
- hibernate
- nixos-rebuild switch <- this will fail
If I reboot, nixos-rebuild switch will work again

So this is almost certainly a desync issue in systemd if hibernated after a hot-switch. I can't say if this might be fixed by the v259 release systemd is working on. That will be the next time I will check this.
