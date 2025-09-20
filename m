From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Sat, 20 Sep 2025 02:22:31 +0000
Message-ID: <437723.rc2365027289@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2361101036@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2361101036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2365027289
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -195,8 +195,44 @@ let
> [...]
> +      type = types.listOf (types.attrsOf types.anything);
> +      example = literalExpression ''
> +        with lib.licenses; [
> +          amd
> +          wtfpl
> +        ]
> +      '';
> +    };

I know you said rhetorical... but I only recently found out that `config` can also be a function which accepts an attribute set containing only `pkgs`:

https://github.com/NixOS/nixpkgs/blob/31c1c19e4828ef391f8d80310031de51306b26de/pkgs/top-level/default.nix#L114-L117

So... I guess you *can* use `pkgs` (and subsequently, `lib`) in `config`.
