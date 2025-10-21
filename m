From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 06:37:19 +0000
Message-ID: <437073.rc2446863940@nixpkgs.nixlore.dev>
In-Reply-To: <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2446863940
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,165 +4,493 @@
> [...]
> +      writeText "static_config.json" (toJSON cfg.static.settings)
>      else
> -      cfg.staticConfigFile;
> +      cfg.static.file;
>  
> -  finalStaticConfigFile =
> -    if cfg.environmentFiles == [ ] then staticConfigFile else "/run/traefik/config.toml";
> +  finalStaticFile = if !cfg.useEnvSubst then staticFile else "/run/traefik/config.json";

Would it be better to move this to a `readonly` option instead? That would expose the underlying mechanism and allow easy checking of the config in `nix repl` for debugging
