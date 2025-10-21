From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 07:09:56 +0000
Message-ID: <437073.rc2446962561@nixpkgs.nixlore.dev>
In-Reply-To: <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2446962561
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,165 +4,493 @@
> [...]
> +        example = literalExpression "/path/to/dynamic_config.toml";
> +        type = nullOr path;
> +        description = ''
> +          Path to traefik's dynamic configuration to use.
> +
> +          ::: {.note}
> +          Using this option has precedence over {option}`services.traefik.dynamic.settings`
> +          :::

This should be double checked, I'm not entirely sure if that's the case. IIRC if both are set it should just fail the assertion
