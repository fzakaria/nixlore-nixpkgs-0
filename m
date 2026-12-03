From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 14:33:26 +0000
Message-ID: <591060.rc4786246818@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4786246818
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,148 @@
> [...]
> +  files = "${ghc-bootstrap-src}/ghc622";
> +  inc = "${tree}/ghc/includes";
> +
> +  # ghc/utils/unlit, which the driver runs on .lhs sources
> +  unlit = runCommandCC "ghc-6.2.2-unlit" { hardeningDisable = [ "all" ]; } ''
> +    gcc -std=gnu89 -Wno-implicit-int -Wno-implicit-function-declaration \
> +      -include string.h ${tree}/ghc/utils/unlit/unlit.c -o "$out"
> +  '';

This feels like it should be its own proper `stdenv.mkDerivation` with the binary going to `$out/bin` and with a `mainProgram`. Also, `hardeningDisable = [ "all" ];` seems like it really should have a better explanation. Oh, and also it should use normal `cc` instead of `gcc` so that other C compilers should be used.
