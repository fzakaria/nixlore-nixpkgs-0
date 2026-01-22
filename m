From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 06:06:10 +0000
Message-ID: <482512.rc2715432816@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2715103645@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2715103645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2715432816
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -5,164 +5,430 @@
> [...]
> +      writeText "static_config.json" (toJSON cfg.static.settings)
>      else
> -      cfg.staticConfigFile;
> +      cfg.static.file;
>  
> -  finalStaticConfigFile =
> -    if cfg.environmentFiles == [ ] then staticConfigFile else "/run/traefik/config.toml";
> +  finalStaticFile = if !cfg.useEnvSubst then staticFile else "/run/traefik/config.json";

Ehh, that seems unnecessary to be honest. Users don't really need to know how nix generates JSON files.
