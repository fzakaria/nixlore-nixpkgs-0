From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: feature option `enableWsi`
Date: Sat, 23 May 2026 15:36:28 +0000
Message-ID: <523394.rc3293041920@nixpkgs.nixlore.dev>
In-Reply-To: <523394.patch.08d29d4cac99@nixpkgs.nixlore.dev>
References: <523394@nixpkgs.nixlore.dev> <523394.patch.08d29d4cac99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523394#discussion_r3293041920
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamescope.nix b/nixos/modules/programs/gamescope.nix
> @@ -75,7 +77,10 @@ in
>        };
>      };
>  
> -    environment.systemPackages = lib.mkIf (!cfg.capSysNice) [ gamescope ];
> +    environment.systemPackages = lib.concatLists [
> +      (lib.mkIf (!cfg.capSysNice) [ gamescope ])
> +      (lib.mkIf cfg.enableWsi [ pkgs.gamescope-wsi ])

This is wrong, it should go into `hardware.graphics.extraPackages`, and probably similarly for 32-bit.
