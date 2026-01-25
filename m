From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Sun, 25 Jan 2026 21:08:14 +0000
Message-ID: <471684.rc2725922715@nixpkgs.nixlore.dev>
In-Reply-To: <471684.rc2698677679@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev> <471684.rc2698677679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2725922715
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/websurfx.nix b/nixos/modules/services/web-apps/websurfx.nix
> @@ -0,0 +1,120 @@
> [...]
> +              redis_url = "redis://127.0.0.1:${toString cfg.redis.port}";
> +            }
> +            // cfg.settings
> +          )
> +        }' > ".config/websurfx/config.lua"
> +      '';
> +      script = lib.getExe cfg.package;
> +      serviceConfig = {

Actually, it depends of what you want to do. From what I see https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/systemd-unit-options.nix#L484-L535, using `preStart` will use the `makeJobScript` function, which will create a new Nix derivation with your executable script.

Using `serviceConfig.ExecStartPre` would not create a new Nix derivation, see https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/systemd-unit-options.nix#L382-L393.

I feel it's more appropriated to use `serviceConfig` but maybe I'm wrong :D.
