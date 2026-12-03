From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:29:32 +0000
Message-ID: <591060.rc4792447512@nixpkgs.nixlore.dev>
In-Reply-To: <591060.rc4786307813@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.rc4786307813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792447512
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,148 @@
> [...]
> +    compile() {
> +      timeout 1800 ${stage1}/bin/ghc +RTS -K5M -RTS "-B$top" -v1 -C \
> +        -fglasgow-exts -cpp -Iinclude '-#include' HsBase.h -funbox-strict-fields \
> +        -package-name base -O "$@" "$src" > "$log" 2>&1
> +    }
> +    mkdir -p ../../logs ../../obj
> +    sh ${files}/tools/base-rebuild-order.sh . ${inc} ${files}/base/after-hsc2hs.txt > "$NIX_BUILD_TOP/base-order.txt"
> +    test $(wc -l < "$NIX_BUILD_TOP/base-order.txt") = 147

Makes sense. Any chance you could remove the magic number by deriving it from the sources instead?
