From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:40:20 +0000
Message-ID: <591060.rc4792558934@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792558934
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,213 @@
> [...]
> +        "$modpath.hc" -o "../../obj/$(echo "$module" | tr . _).o"
> +    done
> +
> +    # cbits/*.c without ilxstubs and consUtils, and the Control.Concurrent stub
> +    cflags="-std=gnu89 -O -w -fno-pie -DNO_REGS -DUSE_MINIINTERPRETER -DCOMPILING_STDLIB
> +            -D__GLASGOW_HASKELL__=622 -I${inc} -I${tree}/ghc/rts"
> +    mkdir ../../cbits
> +    for c in cbits/*.c; do

The variable naming comment wasn't a one-off for that specific section, sorry, I really think that the variables should be made clear across this entire PR.
