From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 05 Dec 2026 15:03:16 +0000
Message-ID: <591060.rc4811570045@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4811570045
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix
> @@ -0,0 +1,292 @@
> [...]
> +        mkdir -p ${stage} logs
> +        cp -r --no-preserve=mode ${src}/ghc src
> +        compilerSrc="$PWD/src/compiler"
> +        ${lib.optionalString fixups ''fixupsDir="$PWD/fixups"; sh ${chainFiles}/tools/make-fixups.sh "$compilerSrc" ${chainFiles}/stage2/fixups "$fixupsDir"''}
> +        importDirs=
> +        for dir in utils basicTypes types hsSyn prelude rename typecheck deSugar coreSyn \
> +                   specialise simplCore stranal stgSyn simplStg codeGen absCSyn main \
> +                   profiling parser cprAnalysis compMan ndpFlatten; do

Again, would love for these to be derived at runtime but also this is nitpicky
