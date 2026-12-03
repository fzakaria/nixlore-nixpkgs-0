From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:48:33 +0000
Message-ID: <591060.rc4792648303@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792648303
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/fixpoint.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/fixpoint.nix
> @@ -0,0 +1,50 @@
> [...]
> +      echo "stage 3 and stage 4 bin/ghc differ: $(cmp -l ${stage3}/bin/ghc ${stage4}/bin/ghc | wc -l) bytes"
> +    fi
> +  } > report.txt
> +  cat report.txt
> +  [ "$fixdiff" = 0 ] || { echo "no fixed point: stage 5 and stage 4 differ"; exit 1; }
> +  mkdir "$out"
> +  cp report.txt "$out/"
> +''

Even this is large enough that it might benefit from a split + replaceVars. Possibly even a `mkDerivation` with `builder = ./builder.sh;`
