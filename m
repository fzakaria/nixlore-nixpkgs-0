From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Fri, 23 Jan 2026 15:24:47 +0000
Message-ID: <482512.rc2721679103@nixpkgs.nixlore.dev>
In-Reply-To: <482512.patch.ee9fdd67b9cb@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.patch.ee9fdd67b9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2721679103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,528 @@
> [...]
> -        }
> -      )
> -    else
> -      cfg.staticConfigFile;
> -
> -  finalStaticConfigFile =
> -    if cfg.environmentFiles == [ ] then staticConfigFile else "/run/traefik/config.toml";
> +  finalStaticFile = if !cfg.useEnvSubst then staticFile else "/run/traefik/config.json";

```suggestion
  finalStaticFile = if cfg.useEnvSubst then "/run/traefik/config.json" else staticFile;
```
avoiding not in if then else makes the code easier to understand
