From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 05 Dec 2026 15:02:11 +0000
Message-ID: <591060.rc4811566203@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4811566203
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix
> @@ -0,0 +1,292 @@
> [...]
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      ulimit -s unlimited
> +      cp -r --no-preserve=mode ${src}/libraries/haskell98 haskell98
> +      ${mkTopdir "\"$PWD/haskell98\""}
> +      cd haskell98

Consider moving this to `unpackPhase`
