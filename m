From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matter-server: migrate to compatibility layer for matterjs-server
Date: Mon, 21 Sep 2026 07:21:03 +0000
Message-ID: <565383.rc4060001012@nixpkgs.nixlore.dev>
In-Reply-To: <565383.patch.bf100780fb44@nixpkgs.nixlore.dev>
References: <565383@nixpkgs.nixlore.dev> <565383.patch.bf100780fb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565383#discussion_r4060001012
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -54,109 +58,35 @@ in
> [...]
> -                paa-root-cert-dir = ''"$CERT_DIR"'';
> -                ota-provider-dir = ''"$OTA_UPDATE_DIR"'';
> +                production-mode = true;
>                }
>                // cfg.extraArgs
> -            )
> +            ))
> +            ++ mjs-cfg.extraArgs

I'm honestly not a big fan of plugging random overrides into matterjs-server.
