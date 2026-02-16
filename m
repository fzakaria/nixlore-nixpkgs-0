From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-install: fix build when cross compiling
Date: Mon, 16 Feb 2026 08:39:14 +0000
Message-ID: <490936.rc2811242410@nixpkgs.nixlore.dev>
In-Reply-To: <490936.patch.04349a7338b7@nixpkgs.nixlore.dev>
References: <490936@nixpkgs.nixlore.dev> <490936.patch.04349a7338b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490936#discussion_r2811242410
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1942,7 +1943,7 @@ builtins.intersectAttrs super {
>      ++ old.buildTools or [ ];
>      postInstall = old.postInstall + ''
>        mkdir -p "$out/share/man/man1"
> -      "$out/bin/cabal" man --raw > "$out/share/man/man1/cabal.1"

Why do we even call `$out/bin/cabal` here? Shouldn't we call the *build tool* `cabal` in this case?
