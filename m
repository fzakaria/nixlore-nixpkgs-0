From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: restart the service when the package or the config is changed
Date: Tue, 18 Aug 2026 10:55:42 +0000
Message-ID: <553738.rc3803389674@nixpkgs.nixlore.dev>
In-Reply-To: <553738.rc3799490933@nixpkgs.nixlore.dev>
References: <553738@nixpkgs.nixlore.dev> <553738.rc3799490933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553738#discussion_r3803389674
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
> @@ -92,6 +92,8 @@ in
>            ]
>          );
>  
> +        restartTriggers = [ cfg.package ];

I used `config.environment.etc."gamemode.ini".source` instead of `configFile` because the module doesn't have `configFile` option and the user might want to overwrite the former for some reason. But let me know if you prefer the latter.
