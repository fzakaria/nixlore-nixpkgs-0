From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: warn to drop in the future
Date: Tue, 20 Oct 2026 02:53:01 +0000
Message-ID: <477665.c6282220035@nixpkgs.nixlore.dev>
In-Reply-To: <477665@nixpkgs.nixlore.dev>
References: <477665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477665#issuecomment-6282220035
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like `nixos-hardware` only supports raspberry 2, 3, 4, and 5, where as nixpkgs previously provided kernels for 1, 2, 3, and 4. I have what I'm pretty sure is a raspberry pi 1B, which does not appear to be supported in `nixos-hardware`. Just using the rpi 2 kernel wouldn't work since the rpi2 is armv7 while the rpi1 is armv6. Also this PR did not update `nixos/modules/installer/sd-card/sd-image-raspberrypi.nix`, which still references `linuxKernel.packages.linux_rpi1`.

The Pi 1 kernel support was included in the migration https://github.com/NixOS/nixos-hardware/pull/1737: the shared kernel expression retains `rpiVersion = 1` and the corresponding device-tree handling.

The missing piece is a Pi 1 board module. `nixos-hardware` already lacked that module before the migration, which updated the existing Pi 2–5 profiles without adding a new Pi 1 profile.

I have already open a PR: https://github.com/NixOS/nixos-hardware/pull/2073 A major challenge in filling this gap is the lack of testing on actual Pi 1 hardware. Help from someone who can test on a Pi 1 would be very valuable.
