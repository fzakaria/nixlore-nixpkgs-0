From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 00:25:45 +0000
Message-ID: <437073.rc2446436294@nixpkgs.nixlore.dev>
In-Reply-To: <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2446436294
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,142 +4,421 @@
> [...]
>        };
>      };
>  
> -    dynamicConfigFile = mkOption {
> -      default = null;
> -      example = literalExpression "/path/to/dynamic_config.toml";
> -      type = types.nullOr types.path;
> +    extraFiles = mkOption {

@TheRealGramdalf What is the `extraFiles` option for? Seems redundant when `dynamic.settings` will merge multiple definitions anyway.
