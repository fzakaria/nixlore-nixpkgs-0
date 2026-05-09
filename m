From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 18:55:35 +0000
Message-ID: <513858.rc3213730344@nixpkgs.nixlore.dev>
In-Reply-To: <513858.patch.152d862bb082@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.patch.152d862bb082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213730344
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -468,24 +468,44 @@ let
> [...]
> -        );
> +        buildBuildOutputs =
> +          if depsBuildBuild == [ ] then
> +            [ ]
> +          else
> +            map (drv: getDev drv.__spliced.buildBuild or drv) (
> +              checkDependencyList "depsBuildBuild" depsBuildBuild
> +            );

Have you tried inlining this `map` into the leaf case of `checkDependencyList`, as I suggested earlier? It may be less ugly code‐wise, and I’d guess it’d be faster. It could either take `"buildBuild"` as a string, or `(drv: getDev drv.__spliced.buildBuild or drv)` as a function if that ends up being faster.
