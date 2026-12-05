From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 05 Dec 2026 14:53:58 +0000
Message-ID: <591060.rc4811528378@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4811528378
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage1.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage1.nix
> @@ -0,0 +1,75 @@
> [...]
> +    # HsVersions.h pick the pre-hierarchical module names the shims provide.
> +    cppDefines="-D__HASKELL__=98 -D__HASKELL1__=5 -D__GLASGOW_HASKELL__=408 -D__HASKELL98__ -D__CONCURRENT_HASKELL__"
> +    searchPath="-i${chainFiles}/hsboot -i${chainFiles}/shims -i${ghc-bootstrap-src}/common/shims
> +                -i${chainFiles}/shims-ghc -i${chainFiles}/shims-h98 -i${tree.config}"
> +    for dir in "$compilerDir"/*/; do searchPath="$searchPath -i''${dir%/}"; done
> +    searchPath="$searchPath -i$compilerDir -I$compilerDir -I${tree}/ghc/includes"
> +
> +    ulimit -s unlimited 2>/dev/null || ulimit -s 4000000

```suggestion
    ulimit -s unlimited
```

Other stages do it this way, I don't know why this one is different. The bootstrap fails if the later stages fail anyway.
