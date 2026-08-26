From: "Rockets31" <Rockets31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot NixOS Live ISO image from GRUB
Date: Wed, 26 Aug 2026 19:59:55 +0000
Message-ID: <459766.c5430422766@nixpkgs.nixlore.dev>
In-Reply-To: <459766@nixpkgs.nixlore.dev>
References: <459766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459766#issuecomment-5430422766
X-GitHub-Login: Rockets31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working, booting nixos-graphical-26.05.590.ec942ba042da-x86_64-linux.iso image from GRUB. It took me some time getting my head around nixos system. It is doing lots of things different from distros as archlinux, debian, fedora, gentoo, slackware... But pretty interesting... In the end, I did only two things: 1. Activating ext4 & exfat support for convenience reasons and 2. invoking findiso-hook for booting nixos-26.05.iso image residing on ext4, exfat or fat filesystem (-> initrd: "nixos-26.05.gz"). It is built for using with [MultiOS-USB](https://github.com/Mexit/MultiOS-USB), but it works with any GRUB loopback-setup.  For using with MultiOS-USB, do following steps:

1. Copy nixos-graphical-26.05.590.ec942ba042da-x86_64-linux.iso into "ISOs" directory.
2. Create following directory tree: "/MultiOS-USB/config_priv/NixOS" (the only non existing directory should be "NixOS").
3.  Copy files "nixos-26.05.gz" & "nixos-26.05-live.cfg.txt" into it. Rename "nixos-26.05-live.cfg.txt" to "nixos-26.05-live.cfg".
4.  Reboot into MultiOS-USB & start "nixos-graphical-26.05.590.ec942ba042da-x86_64-linux.iso [config_priv]".

- "nixos-26.05.gz" is initrd archive with filesystem-drivers and findiso-hook
- "nixos-26.05-live.cfg.txt" is grub-menu file, rename it to "nixos-26.05-live.cfg"

[nixos-26.05.gz](https://github.com/user-attachments/files/31486281/nixos-26.05.gz)
[nixos-26.05-live.cfg.txt](https://github.com/user-attachments/files/31486288/nixos-26.05-live.cfg.txt)
