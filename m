From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-enable MODULE_DECOMPRESS and fix out-of-tree module packages
Date: Thu, 06 Aug 2026 06:44:55 +0000
Message-ID: <549751.rc3726490116@nixpkgs.nixlore.dev>
In-Reply-To: <549751.r4871786893@nixpkgs.nixlore.dev>
References: <549751@nixpkgs.nixlore.dev> <549751.r4871786893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549751#discussion_r3726490116
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/check-module-compression.sh b/pkgs/os-specific/linux/kernel/check-module-compression.sh
> @@ -0,0 +1,56 @@
> +# shellcheck shell=bash
> +
> +# This setup hook ensures CONFIG_MODULE_DECOMPRESS works, which enables
> +# in-kernel module decompression. This is based on the logic in
> +# <linux/kernel/module/decompress.c>.
> +checkModuleCompressionHook() {
> +  echo "Executing checkModuleCompressionHook"

I believe this is already handled by https://github.com/NixOS/nixpkgs/blob/b5255fb193f005e3c538cded9b15589a0cd5e985/pkgs/stdenv/generic/setup.sh#L155, though not visible at the default log level.

Also, I'd recommend using the nixLog family of functions (see setup.sh) instead of echo.
