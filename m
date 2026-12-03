From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 23:03:12 +0000
Message-ID: <591060.rc4792800475@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792800475
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    for p in ${files}/rts/patches/*.patch; do
> +      msg=$(patch -p1 -N -i "$p" 2>&1) || { echo "$msg"; echo "FAILED: $p"; exit 1; }
> +      case "$msg" in *fuzz*|*offset*) echo "$msg"; echo "INEXACT: $p"; exit 1 ;; esac
> +    done

Hm... correct me if I'm wrong, but the standard `patchPhase` checks the `patches` bash variable right? If so, we could just add the files matching the `${files}/rts/patches/*.patch` glob to the existing bash array and reuse the machinery.
