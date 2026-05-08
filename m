From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: re-install grub on package change
Date: Fri, 08 May 2026 08:38:44 +0000
Message-ID: <495788.c4404986038@nixpkgs.nixlore.dev>
In-Reply-To: <495788@nixpkgs.nixlore.dev>
References: <495788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495788#issuecomment-4404986038
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My hypothesis is that the commit itself is not a root *cause*, but the root *trigger* that causes a – until now – silently-wrong grub config to take effect.

I'd be okay to revert this on both branches though for now, as long as there is a perspective of investigating these failures any further.
So @provokateurin: Can you please provide the following details:

- You are using legacy/BIOS boot, correct?
- please provide `fdisk -l /dev/nvme0n1`
- all your `boot.loader.grub` option values from your config.

You might be missing a small BIOS partition on your disk, [see the "GPT" section](https://www.gnu.org/software/grub/manual/grub/grub.html#BIOS-installation). In contrast to DOS-style partitions and their MBR, on GPT-formatted disks there is not enough space to embed grub, so a dedicated space – the partition – needs to be assigned. That partition is then – in my understanding – auto-detected by grub at install time based on its partition type.
