From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Wed, 24 Sep 2025 23:35:08 +0000
Message-ID: <445544.rc2377292559@nixpkgs.nixlore.dev>
In-Reply-To: <445544.rc2373641158@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.rc2373641158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2377292559
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1491,164 +1491,194 @@ in
> [...]
> +            }
> +          ) (filter (vhostConfig: vhostConfig.useACMEHost == null) acmeEnabledVhosts)
> +          ++ map (
> +            vhostConfig:
> +            nameValuePair vhostConfig.useACMEHost {
> +              reloadServices = [ "nginx.service" ];
> +            }
> +          ) (filter (vhostConfig: vhostConfig.useACMEHost != null) acmeEnabledVhosts);

Oh yeah my bad!
