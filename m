From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: Runtime D3 power management not working
Date: Sun, 10 May 2026 18:12:27 +0000
Message-ID: <518773.c4415986155@nixpkgs.nixlore.dev>
In-Reply-To: <518773@nixpkgs.nixlore.dev>
References: <518773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518773#issuecomment-4415986155
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things to check:
1. What version of the driver are you using and is arch using the same driver? Mostly to rule out weirdness with the driver itself. If they aren't the same could you try a different version of the driver and see if that resolves the issue.
2. `udevadm test -a bind /sys/bus/pci/devices/0000:01:00.0/` will tell you what actions udev will take for the given device, if that looks correct then the problem is probably not with the udev rules.
