From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 14:36:16 +0000
Message-ID: <591060.rc4786285887@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4786285887
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,148 @@
> [...]
> +    ln -s ../libraries "$top/libraries"
> +    cd libraries/base
> +
> +    ${tree.genprimopcode}/bin/genprimopcode --make-haskell-wrappers \
> +      < ${tree}/ghc/compiler/prelude/primops.txt > GHC/PrimopWrappers.hs
> +    # HsBase.h has K&R definitions
> +    for h in System/CPUTime System/Time System/Posix/Signals Text/Regex/Posix; do
> +      ${hsc2hs}/bin/hsc2hs --template=${hsc2hs}/share/template-hsc.h --cc=gcc --ld=gcc \

```suggestion
      ${lib.getExe hsc2hs} --template=${hsc2hs}/share/template-hsc.h --cc=gcc --ld=gcc \
```

Or: why is this not in `nativeBuildInputs`?
