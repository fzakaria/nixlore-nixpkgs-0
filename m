From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: init module
Date: Wed, 06 May 2026 12:58:00 +0000
Message-ID: <470366.rc3195571095@nixpkgs.nixlore.dev>
In-Reply-To: <470366.patch.9bcddd22fd54@nixpkgs.nixlore.dev>
References: <470366@nixpkgs.nixlore.dev> <470366.patch.9bcddd22fd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470366#discussion_r3195571095
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/zswap.nix b/nixos/modules/system/boot/zswap.nix
> @@ -0,0 +1,182 @@
> [...]
> +    # This ensures zswap parameters are properly set and maintained during system rebuilds
> +    boot.kernel.sysfs.module.zswap.parameters = {
> +      enabled = true;
> +      compressor = cfg.compressor;
> +      zpool = cfg.zpool;
> +      max_pool_percent = cfg.maxPoolPercent;
> +      accept_threshold_percent = cfg.acceptThresholdPercent;
> +      shrinker_enabled = true;

This doesn't respect the shrinker option.
