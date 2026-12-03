From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:59:07 +0000
Message-ID: <591060.rc4792758642@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792758642
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
> @@ -0,0 +1,194 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    export PATH="$NIX_BUILD_TOP/bin:$PATH"
> +    make install 2>&1 | tee install.log
> +    test "''${PIPESTATUS[0]}" = 0
> +    ! grep -n '\*\*\* \[' install.log || { echo "a make install step failed above"; exit 1; }

This seems like error reporting is broken; if so let's consider fixing it properly rather than working around the bug
