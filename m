From: "gnull" <gnull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: mark the firmware partition as bootable, not root
Date: Fri, 09 Jan 2026 06:52:00 +0000
Message-ID: <477779.c3727459324@nixpkgs.nixlore.dev>
In-Reply-To: <477779@nixpkgs.nixlore.dev>
References: <477779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477779#issuecomment-3727459324
X-GitHub-Login: gnull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this makes a lot of sense. The problem was in my setup then, it treats firmware partition as what was traditionally /boot and puts extlinux.conf as well as kernels and initramfs under /boot/firmware. I inherited this setup from someone else, and somehow never questioned this part 😔. Thanks a lot for the help!

https://github.com/gnull/nixos-rk3588/blob/b55ff1e86e3695aac4ff6ad6b14c410b99977f08/examples/upstream-opi/sdcard.nix#L24

This is the setup, the key thing is that `populateFirmwareCommands` is actually doing the job of `populateRootCommands` and putting what's usually in /boot (of root partition) into /boot/firmware.
