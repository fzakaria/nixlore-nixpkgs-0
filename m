From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: Remove BIOS boot partition
Date: Thu, 12 Mar 2026 07:59:55 +0000
Message-ID: <499070.c4044745387@nixpkgs.nixlore.dev>
In-Reply-To: <499070@nixpkgs.nixlore.dev>
References: <499070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499070#issuecomment-4044745387
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you test this considering you made such a rushed change?

I don't think you can call it rushed when it was already approved by the package's maintainer, the same one who had approved the previous PR. This is especially considering my background as the ISO maintainer, as I am the main person consistently testing the calamares installer, and have some significant experience fixing it.

And yes, I did test this change substantially by installing and booting with btrfs, ext4, EFI, BIOS, encryption, and no encryption, in each possible configuration, which is what I normally do when testing the calamares installer (except now I had to multiply it for different file systems). I saw no issues.

> This partition was deliberately added in https://github.com/NixOS/nixpkgs/pull/475297 after testing BIOS/GRUB and EFI/systemd-boot across ext4, btrfs, xfs and f2fs in QEMU. It wasn't accidental.
>
> It exists to give GRUB a reliable ext4 /boot on BIOS systems. Without it, btrfs installs are prone to failure given the known limitations of GRUB's btrfs support. I didn't reproduce the unused encrypted partition behavior described here in any of those configurations.

I'm not sure how you wouldn't have reproduced it; it's unconditional (not dependent on encryption or anything). I've actually wanted to do some kind of a `/boot` partition in our calamares installer for BIOS+grub installs for a long time now, because I agree it's good if the boot loader only needs to know how to read from simplest possible storage. But we haven't been able to do that because of exactly this limitation in calamares; it doesn't have a  way for us to specify a `/boot` partition for both BIOS and EFI without creating this redundant partition on EFI systems. This is not an acceptable regression, so I never did it.

If there are issues with grub and btrfs, then by all means let's find a way to solve those problems. But my testing with grub+btrfs yielded no issues, so I think we're in a better state now than we were before, given that the overwhelming majority of our users are on EFI. Unfortunately calamares won't let us have the `/boot` partition on BIOS systems like we want (unless anyone's willing to get some changes upstream), and I'd *really* prefer not to have some big chunk of extra logic just for the grub+btrfs use case, so I'm inclined to think the simplest thing for us would be to disallow grub+btrfs at all in the GUI. After all, BIOS is something we only support as much as we *have to*, and users can still perform manual partitioning in the GUI if they want.
