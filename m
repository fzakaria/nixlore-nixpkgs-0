From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Sat, 04 Oct 2025 16:11:02 +0000
Message-ID: <448238.rc2404071854@nixpkgs.nixlore.dev>
In-Reply-To: <448238.patch.c78079059a3e@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev> <448238.patch.c78079059a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#discussion_r2404071854
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -382,7 +406,24 @@ in
> [...]
> +              '${attrPathToIndex attrPath} = $secret' /run/immich/config.json > "$tmp"
> +            mv "$tmp" /run/immich/config.json
> +          '') cfg.secretSettings
> +        )
> +      );
> +
>        serviceConfig = commonServiceConfig // {
> +        LoadCredential = lib.mapAttrsToListRecursive (

@SuperSandro2000 I guess you'd want me to wrap this in `mkIf (cfg.secretSettings != { })`?
