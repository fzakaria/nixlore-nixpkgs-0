From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 06:04:26 +0000
Message-ID: <482512.rc2715429003@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2715103645@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2715103645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2715429003
X-GitHub-Login: TheRealGramdalf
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

Right now the functionality is hidden in the source code; creating a read-only option allows end users to see how the configuration is applied to the program without the risk of people modifying it and breaking things. 
I believe this was on the todo list in the merged PR, there may be more info there
