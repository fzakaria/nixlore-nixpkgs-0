From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: init module
Date: Fri, 08 May 2026 03:53:34 +0000
Message-ID: <470366.rc3206153118@nixpkgs.nixlore.dev>
In-Reply-To: <470366.patch.9bcddd22fd54@nixpkgs.nixlore.dev>
References: <470366@nixpkgs.nixlore.dev> <470366.patch.9bcddd22fd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470366#discussion_r3206153118
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/zswap.nix b/nixos/modules/system/boot/zswap.nix
> @@ -0,0 +1,182 @@
> [...]
> +      default = if zsmallocSupported then "zsmalloc" else "zbud";
> +      defaultText = literalExpression "if kernel >= 6.3 then \"zsmalloc\" else \"zbud\"";
> +      description = ''
> +        Kernel zpool allocator.
> +        'zsmalloc' is strongly recommended for kernels >= 6.3 as it offers the best density.
> +        For older kernels, 'zbud' is the fallback.
> +
> +        Note: 'z3fold' was removed from Linux kernel 6.8 and later.

Do you have a source for this? When I try to look through the kernel's commit history, I see `z3fold` as being deprecated in 6.12 and removed in 6.15, which is also when `zbud` was removed.
