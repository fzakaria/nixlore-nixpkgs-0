From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 20:34:46 +0000
Message-ID: <482512.rc2718541526@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2715104992@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2715104992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2718541526
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -5,164 +5,430 @@
> [...]
> -  staticConfigFile =
> -    if cfg.staticConfigFile == null then
> -      format.generate "config.toml" (
> -        recursiveUpdate cfg.staticConfigOptions {
> -          providers.file.filename = "${dynamicConfigFile}";
> -        }
> -      )
> +  staticFile =

I think it might make sense to expose this to show users how `envsubst` is being used; sometimes the best documentation is the source code itself. Definitely a matter of preference though.
