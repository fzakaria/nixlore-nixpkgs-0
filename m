From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: re-install grub on package change
Date: Wed, 06 May 2026 20:17:55 +0000
Message-ID: <495788.c4391768724@nixpkgs.nixlore.dev>
In-Reply-To: <495788@nixpkgs.nixlore.dev>
References: <495788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495788#issuecomment-4391768724
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having issues with this change while upgrading https://github.com/NixOS/nixpkgs/compare/26ef669cffa904b6f6832ab57b77892a37c1a671...554c1091a91ed3e6621bbb93e29e7119d133b3ae:
```
  lee | updating GRUB 2 menu...
  lee | installing the GRUB 2 boot loader on /dev/nvme0n1...
  lee | Installing for i386-pc platform.
  lee | /nix/store/fxvw2iil27p6km07n5mwk38vs4phc7wq-grub-2.12/sbin/grub-install: warning: this GPT partition label contains no BIOS Boot Partition; embedding won't be possible.
  lee | /nix/store/fxvw2iil27p6km07n5mwk38vs4phc7wq-grub-2.12/sbin/grub-install: error: embedding is not possible, but this is required for cross-disk install.
  lee | /nix/store/0ki6fqk5id55mxa1z4gsgay1q4xjnmi0-install-grub.pl: installation of GRUB on /dev/nvme0n1 failed: Inappropriate ioctl for device
  lee | Failed to install bootloader
  lee | Activation failed: Child process exited with error code: 1
      | Failed: Child process exited with error code: 1
```
Reverting https://github.com/NixOS/nixpkgs/commit/6aea74e291bef1787ac976ee84b54bbeb72a866d fixes the issue for me on 25.11.

This is definitely a serious regression on 25.11 (and unstable!) and the commit should be reverted to until a different working solution is found.

The code changes look sensible and fine to me and I don't understand why they are causing these problems, but they are clearly the root cause.
