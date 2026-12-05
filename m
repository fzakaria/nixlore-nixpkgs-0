From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 05 Dec 2026 15:08:01 +0000
Message-ID: <591060.rc4811593160@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4811593160
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix
> @@ -0,0 +1,292 @@
> [...]
> +            timeout ${toString modTimeout} ${ghc} +RTS -K50M -RTS "-B$topdir" -v1 -C \
> +              -cpp -fglasgow-exts -I. -IcodeGen -InativeGen -Iparser -DOMIT_NATIVE_CODEGEN \
> +              '-#include' '"hschooks.h"' -recomp $importDirs $1 $extraFlags -o "$hcFile" -ohi "$hiFile" "$sourceFile" ) < /dev/null > "$log" 2>&1
> +        }
> +        retryable() {
> +          [ "$1" = 124 ] || [ "$1" = 137 ] || [ "$1" = 134 ] || [ "$1" = 139 ] || \
> +            grep -q -e 'ERR:' -e panic -e impossible -e exhausted -e 'stack overflow' \
> +                    -e Killed -e Segmentation -e 'out of memory' "$log"

OOM should not be retryable.

As for the others, is this another situation similar to https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4786336766? Or is this just to retry for a retry's sake? If the latter, unless it's genuinely flaky, we probably should err on the side of smaller and remove this.
