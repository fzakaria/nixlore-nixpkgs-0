From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: maximise mmap ASLR entropy
Date: Fri, 24 Apr 2026 18:27:34 +0000
Message-ID: <510943.rc3139600343@nixpkgs.nixlore.dev>
In-Reply-To: <510943.rc3139129511@nixpkgs.nixlore.dev>
References: <510943@nixpkgs.nixlore.dev> <510943.rc3139129511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510943#discussion_r3139600343
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -87,6 +92,28 @@ in
> [...]
> +          let
> +            kernel = config.boot.kernelPackages.kernel;
> +            isYes = kernel.config.isYes or (_: false);
> +          in
> +          lib.mkDefault (
> +            if isYes "ARM64_64K_PAGES" then
> +              29
> +            else if isYes "ARM64_16K_PAGES" then

Even 29 wouldn't work on every kernel. For example, RPi 4 vendor kernel (both in Nixpkgs and in nixos-hardware) sets `CONFIG_ARM64_VA_BITS_39=y` [^1], which means the max value is 24 [^2].

[^1]: https://github.com/raspberrypi/linux/blob/7ee4e3228980c49dada14ec98dd74c5dcfdddafc/arch/arm64/configs/bcm2711_defconfig#L50
[^2]: https://github.com/raspberrypi/linux/blob/7ee4e3228980c49dada14ec98dd74c5dcfdddafc/arch/arm64/Kconfig#L325

If we're going to check for kernel config anyway, we might as well check for `ARCH_MMAP_RND_BITS_MAX`, because that's the source of truth for a given kernel.

But if we say we don't care about vendor kernel in nixos-hardware (and RPi ones are going to be removed soon anyway), then I guess 29 is fine.
