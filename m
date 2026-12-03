From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 14:43:14 +0000
Message-ID: <591060.rc4786379717@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4786379717
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,148 @@
> [...]
> +            -D__GLASGOW_HASKELL__=622 -I${inc} -I${tree}/ghc/rts"
> +    mkdir ../../cbits
> +    for c in cbits/*.c; do
> +      b=$(basename "$c" .c)
> +      case "$b" in ilxstubs|consUtils) continue ;; esac
> +      gcc -c $cflags -Iinclude "$c" -o "../../cbits/$b.o"
> +    done
> +    gcc -c $cflags -Iinclude -I. Control/Concurrent_stub.c -o ../../Control_Concurrent_stub.o

```suggestion
      cc -c $cflags -Iinclude "$c" -o "../../cbits/$b.o"
    done
    cc -c $cflags -Iinclude -I. Control/Concurrent_stub.c -o ../../Control_Concurrent_stub.o
```
