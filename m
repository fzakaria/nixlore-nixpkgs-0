From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix loongarch64-linux build
Date: Tue, 14 Apr 2026 11:30:50 +0000
Message-ID: <509871.c4243527972@nixpkgs.nixlore.dev>
In-Reply-To: <509871@nixpkgs.nixlore.dev>
References: <509871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509871#issuecomment-4243527972
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that on LoongArch64 one has [`CONFIG_PSTORE=m`](https://github.com/torvalds/linux/blob/d60bc140158342716e13ff0f8aa65642f43ba053/arch/loongarch/configs/loongson64_defconfig#L1060), so `CONFIG_EFI_VARS_PSTORE=y` is not a valid option.

Also, since #499077 hasn't landed on master, we can't really target staging-nixos (I think?)
