From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: Remove BIOS boot partition
Date: Thu, 12 Mar 2026 18:59:41 +0000
Message-ID: <499070.c4049254991@nixpkgs.nixlore.dev>
In-Reply-To: <499070@nixpkgs.nixlore.dev>
References: <499070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499070#issuecomment-4049254991
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea that's another good point; we really want to be phasing out grub in favor of systemd-boot for EFI and limine for BIOS as much as possible, so any `/boot` partitions we make should really be FAT. (I mean, we're currently *not* limine-forward-thinking, since our BIOS installations don't create a limine-compatible partition *at all*, but certainly creating a new partition that limine can't use is the wrong direction there)

As for moving the ESP to `/efi`, yes, that would be ideal in the long term, but it's a noteworthy departure from longstanding behavior so I'd want to make sure we considered any side effects. But in principle we should be able to mount the ESP at `/efi`, detect the ESP in `nixos-generate-config`, and set `efiSysMountPoint` in `hardware-configuration.nix` (or, somehow adopt the runtime-discovering behavior of upstream systemd tooling). Still though, in this scenario, it isn't preferable to create an extra `/boot` partition for these EFI systems unless we really have to. The upstream posture from systemd is generally that it's better to *only* have the ESP if it's tenable, and only introduce an XBOOTLDR if the ESP alone can't be made to work. e.g. There's the `SupplementFor=` directive for `repart.d`, where the example use case in the documentation is about creating an XBOOTLDR only if the ESP isn't already large enough for purpose.

It'd also be great if we could just do GPT in all cases, since BIOS only cares about the boot sector, not the partition table. Not sure if calamares supports that, but I think it doesn't. I guess what I'm saying is that I wish we could rip out the calamares automatic partitioning and do our own thing with repart or something :P
