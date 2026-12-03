From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 14:36:56 +0000
Message-ID: <591060.rc4786294749@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4786294749
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,148 @@
> [...]
> +    for h in System/CPUTime System/Time System/Posix/Signals Text/Regex/Posix; do
> +      ${hsc2hs}/bin/hsc2hs --template=${hsc2hs}/share/template-hsc.h --cc=gcc --ld=gcc \
> +        --cflag=-std=gnu89 --cflag=-D__GLASGOW_HASKELL__=622 -I${inc} \
> +        -Iinclude -I${inc} -I. "$h.hsc"
> +    done
> +
> +    compile() {
> +      timeout 1800 ${stage1}/bin/ghc +RTS -K5M -RTS "-B$top" -v1 -C \

```suggestion
      timeout 1800 ${lib.getExe' stage1 "ghc"} +RTS -K5M -RTS "-B$top" -v1 -C \
```

Or, if `stage1.meta.mainProgram` is ghc:

```suggestion
      timeout 1800 ${lib.getExe stage1}+RTS -K5M -RTS "-B$top" -v1 -C \
```
