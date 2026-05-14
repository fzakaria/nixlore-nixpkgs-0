From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Thu, 14 May 2026 20:10:30 +0000
Message-ID: <519655.rc3243993355@nixpkgs.nixlore.dev>
In-Reply-To: <519655.rc3237539125@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.rc3237539125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r3243993355
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -75,20 +128,18 @@ in
>        unitConfig.RequiresMountsFor = [ cfg.dataDir ];
>      };
>  
> -    networking.firewall = lib.mkIf cfg.openFirewall {
> -      allowedTCPPorts = [ cfg.listenPort ];
> -    };
> +    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.listenPort ]; };

Tested, and `nix fmt` accepts both. The compact form was a side effect from my local `nixfmt` being configured to strict mode, which is more aggressive.

Since we'll be co-maintaining the module, want to settle on a convention so we don't play tag with these? I prefer strict mode to keep subjective formatting options out of review thread, but I can disable it if you'd rather use multi-line in these scenarios consistently.
