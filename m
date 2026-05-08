From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: re-install grub on package change
Date: Fri, 08 May 2026 11:12:11 +0000
Message-ID: <495788.c4405955859@nixpkgs.nixlore.dev>
In-Reply-To: <495788@nixpkgs.nixlore.dev>
References: <495788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495788#issuecomment-4405955859
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched by grub and disko configs to use `/dev/disk/by-id` and after that I was able to make the upgrade just fine:
```
  lee | updating GRUB 2 menu...
  lee | removing obsolete file /boot/kernels/n7n0bv7iqr0zvn2xj58d6in4dwa81754-nixos-system-lee-25.11pre-git-secrets
  lee | installing the GRUB 2 boot loader on /dev/disk/by-id/nvme-CT1000P1SSD8_2048E4D3A466...
  lee | Installing for i386-pc platform.
  lee | Installation finished. No error reported.
  lee | installing the GRUB 2 boot loader on /dev/disk/by-id/nvme-CT1000P1SSD8_2048E4D3A466...
  lee | Installing for i386-pc platform.
  lee | Installation finished. No error reported.
  lee | installing the GRUB 2 boot loader into /boot...
  lee | Installing for x86_64-efi platform.
  lee | Installation finished. No error reported.
```
So I think the changes from this PR are completely fine, they just surfaced a configuration issue I had.
