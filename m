From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 05 Dec 2026 14:45:00 +0000
Message-ID: <591060.rc4811489807@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4811489807
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,211 @@
> [...]
> +    chmod -R u+w libraries
> +    cp ${chainFiles}/base/topdir/package.conf "$topdir/package.conf"
> +    cp ${chainFiles}/base/topdir/ghc-usage.txt "$topdir/ghc-usage.txt"
> +    cp ${lib.getExe unlit} "$topdir/unlit"
> +    ln -s ${includes} "$topdir/includes"
> +    ln -s ${rts}/lib "$topdir/rts"
> +    ln -s ../libraries "$topdir/libraries"
> +    cd libraries/base

This really looks like it should be an `unpackPhase`
