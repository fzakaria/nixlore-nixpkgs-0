From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: init module
Date: Sat, 13 Dec 2025 11:47:32 +0000
Message-ID: <470366.rc2616256097@nixpkgs.nixlore.dev>
In-Reply-To: <470366.patch.9bcddd22fd54@nixpkgs.nixlore.dev>
References: <470366@nixpkgs.nixlore.dev> <470366.patch.9bcddd22fd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470366#discussion_r2616256097
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/zswap.nix b/nixos/modules/system/boot/zswap.nix
> @@ -0,0 +1,125 @@
> [...]
> +        assertion = (cfg.zpool == "zsmalloc") -> zsmallocSupported;
> +        message = ''
> +          Zswap allocator 'zsmalloc' is not supported on kernel version ${kernelVersion}.
> +          Support for zsmalloc in Zswap was added in Linux 6.3.
> +
> +          Please either:
> +          1. Upgrade your kernel (boot.kernelPackages = pkgs.linuxPackages_latest;).
> +          2. Use a compatible allocator: boot.zswap.zpool = "z3fold";

Please state this is just an example
