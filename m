From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Sat, 13 Dec 2025 15:24:47 +0000
Message-ID: <444337.rc2616365115@nixpkgs.nixlore.dev>
In-Reply-To: <444337.patch.b5b7dd616506@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev> <444337.patch.b5b7dd616506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#discussion_r2616365115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
> @@ -81,12 +83,27 @@ let
> [...]
> +            --replace-fail 'rm -rf $(TMP)' ' ' \
> +            --replace-fail " ar " " ${stdenv.cc.targetPrefix}ar "
> +
> +          sed -i \
> +            's@LIBNCURSES_PATH ?= .*@LIBNCURSES_PATH ?= ${ncurses_static}/lib/libncurses.a@' \
> +            Make.llvm.static
> +        fi
> +

```suggestion
      '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
        # Darwin cannot use 'libtool -static'
          echo "Disabling static LLVM build on Darwin"
          # Replace the whole static target with a no-op
          printf 'all:\n\t@echo "Static LLVM build disabled on Darwin"\n' > Make.llvm.static
       '' + lib.optionalString stdenv.hostPlatform.isLinux ''
          substituteInPlace Make.llvm.static \
            --replace-fail 'mkdir -p $@ && cd $@ && ar -x ../../$<' \
                          'mkdir -p $@ && cd $@ && ar -x ../source/build/lib/libfaust.a && cd ../source/build/'

          substituteInPlace Make.llvm.static \
            --replace-fail 'rm -rf $(TMP)' ' ' \
            --replace-fail " ar " " ${stdenv.cc.targetPrefix}ar "

          sed -i \
            's@LIBNCURSES_PATH ?= .*@LIBNCURSES_PATH ?= ${ncurses_static}/lib/libncurses.a@' \
            Make.llvm.static
        '' + ''
```
