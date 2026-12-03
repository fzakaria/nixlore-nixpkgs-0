From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:58:06 +0000
Message-ID: <591060.rc4792748326@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792748326
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
> @@ -0,0 +1,194 @@
> [...]
> +  # The installed compiler runs gcc by the path given here
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    ./configure --prefix="$out" --with-ghc=${lib.getExe boot} --with-gcc=${stdenv.cc}/bin/gcc \
> +      --host=x86_64-unknown-linux --build=x86_64-unknown-linux --target=x86_64-unknown-linux
> +    grep -q 'with-ghc=${lib.getExe boot}' config.log
> +    grep -q '^WhatGccIsCalled[[:space:]]*=[[:space:]]*${stdenv.cc}/bin/gcc$' mk/config.mk

Oh and


```suggestion
    grep -q '^WhatGccIsCalled[[:space:]]*=[[:space:]]*${lib.getExe stdenv.cc}$' mk/config.mk
```
