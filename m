From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:57:46 +0000
Message-ID: <591060.rc4792744954@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792744954
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
> @@ -0,0 +1,194 @@
> [...]
> +      --host=x86_64-unknown-linux --build=x86_64-unknown-linux --target=x86_64-unknown-linux
> +    grep -q 'with-ghc=${lib.getExe boot}' config.log
> +    grep -q '^WhatGccIsCalled[[:space:]]*=[[:space:]]*${stdenv.cc}/bin/gcc$' mk/config.mk
> +    grep -q '^HostArch_CPP[[:space:]]*=[[:space:]]*x86_64' mk/config.mk
> +    grep -Eq '^HAPPY[[:space:]]*=[[:space:]]*'"$NIX_BUILD_TOP"'/bin/happy$' mk/config.mk
> +    cc -O -w -o gen-htypes ${files}/tools/gen-htypes.c
> +    ./gen-htypes >> mk/config.h
> +    grep -q '^#define HTYPE_INT ' mk/config.h

What do all these greps do? Why are they needed? Is this something we could fix properly with some patches instead?
