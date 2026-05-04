From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntsync: new module for improved wine/proton sync compat, enabled by default with Steam
Date: Mon, 04 May 2026 06:18:34 +0000
Message-ID: <516311.rc3179679399@nixpkgs.nixlore.dev>
In-Reply-To: <516311.patch.ef01a62666e3@nixpkgs.nixlore.dev>
References: <516311@nixpkgs.nixlore.dev> <516311.patch.ef01a62666e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516311#discussion_r3179679399
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -241,6 +241,11 @@ in
>  
>      hardware.steam-hardware.enable = true;
>  
> +    # ntsync is enabled by default if the module is available in Proton 11 onwards.
> +    hardware.ntsync.enable = lib.mkDefault (
> +      lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.14"

Not a fan of duplicating the conditional here, but can't quickly think of a better way to do this...
