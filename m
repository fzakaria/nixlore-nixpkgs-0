From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 14:37:31 +0000
Message-ID: <591060.rc4786302459@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4786302459
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,148 @@
> [...]
> +        -fglasgow-exts -cpp -Iinclude '-#include' HsBase.h -funbox-strict-fields \
> +        -package-name base -O "$@" "$src" > "$log" 2>&1
> +    }
> +    mkdir -p ../../logs ../../obj
> +    sh ${files}/tools/base-rebuild-order.sh . ${inc} ${files}/base/after-hsc2hs.txt > "$NIX_BUILD_TOP/base-order.txt"
> +    test $(wc -l < "$NIX_BUILD_TOP/base-order.txt") = 147
> +    for m in $(cat "$NIX_BUILD_TOP/base-order.txt"); do
> +      p=$(echo "$m" | tr . /); log="../../logs/$m.log"

Can we perhaps use slightly more descriptive variable names? It's hard to follow this.
