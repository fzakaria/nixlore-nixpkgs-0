From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Fri, 23 Jan 2026 22:18:15 +0000
Message-ID: <482512.rc2723050789@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2721677468@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2721677468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2723050789
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,528 @@
> [...]
> +  jsonValue = (pkgs.formats.json { }).type;
>  
> -  dynamicConfigFile =
> -    if cfg.dynamicConfigFile == null then
> -      format.generate "config.toml" cfg.dynamicConfigOptions
> +  staticFile =
> +    if cfg.static.file == null then
> +      writeText "static_config.json" (toJSON cfg.static.settings)

Ended up using the formats generator since that's what's more commonly used in nixos modules anyway
