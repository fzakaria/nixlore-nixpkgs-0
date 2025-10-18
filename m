From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixos: non-functioning micro-sd card slot on intel compute stick (STCK1A8LFC)
Date: Sat, 18 Oct 2025 12:14:06 +0000
Message-ID: <451361.c3418377043@nixpkgs.nixlore.dev>
In-Reply-To: <451361@nixpkgs.nixlore.dev>
References: <451361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451361#issuecomment-3418377043
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to get to the bottom of this and found a way to fix it - https://github.com/NixOS/nixos-hardware/pull/1644.

Here's a brief explanation of the issue:
> The sdhci-acpi driver expects a cd (card-detect) GPIO from the first Gpio/GpioInt entry in the device's _CRS.
> Unfortunately, the first entry is a GpioInt, which the driver cannot use for card detection (it only supports plain Gpio).
> As a result, the driver fails to detect the SD card.
> The SSDT patch explicitly directs the driver to use the second Gpio resource (index 1), which is the correct Gpio entry for card detection.

I assume this issue shouldn't have been present on Ubuntu 14.04, which this device originally came preinstalled with. That said, I got the device used and with a different OS pre-installed, so I wouldn't have been able to confirm that.

I can only assume that either:
a) the OEM OS was customised somehow
b) earlier BIOS versions had different ACPI tables, and one of the later versions broke it
c) the way these types of ACPI resources are found/enumerated changed at some point in the kernel

I haven't gone the distance to confirm any of these assumptions, and currently I am not planning to - I'm just happy to have this working!
