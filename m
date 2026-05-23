From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: feature option `enableWsi`
Date: Sat, 23 May 2026 15:50:45 +0000
Message-ID: <523394.rc3293061797@nixpkgs.nixlore.dev>
In-Reply-To: <523394.rc3293041920@nixpkgs.nixlore.dev>
References: <523394@nixpkgs.nixlore.dev> <523394.rc3293041920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523394#discussion_r3293061797
X-GitHub-Login: Malix-Labs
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

addressed in 0a247703e9a4b75a8b3038f00bf2486f5b44862d
