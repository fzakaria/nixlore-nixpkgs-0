From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Thu, 18 Sep 2025 20:29:13 +0000
Message-ID: <437723.rc2361101036@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.f5deefd4631e@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.f5deefd4631e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2361101036
X-GitHub-Login: SomeoneSerge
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

Rhetorical question: how does one access `lib.licenses` on the first `import nixpkgs` instantiation?
