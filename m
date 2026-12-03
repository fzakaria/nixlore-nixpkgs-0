From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:36:17 +0000
Message-ID: <591060.rc4792518477@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792518477
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix
> @@ -0,0 +1,94 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ulimit -s unlimited
> +    mkdir -p "$out/bin" "$out/libraries/parsec"
> +    sh ${files}/tools/side-package-conf.sh "$out" > "$out/package.conf"
> +    grep -q "$out/libraries/parsec" "$out/package.conf"
> +    cat > "$out/bin/ghc" <<EOF

Why are we writing to `$out` in `buildPhase`? This looks like something that should be split out into its own (small!) file and `replaceVars`'d and `install`ed (again, avoids a `cp + chmod`)
