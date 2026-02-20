From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-install: fix build when cross compiling
Date: Fri, 20 Feb 2026 00:52:44 +0000
Message-ID: <490936.rc2830852367@nixpkgs.nixlore.dev>
In-Reply-To: <490936.rc2811242410@nixpkgs.nixlore.dev>
References: <490936@nixpkgs.nixlore.dev> <490936.rc2811242410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490936#discussion_r2830852367
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1942,7 +1943,7 @@ builtins.intersectAttrs super {
>      ++ old.buildTools or [ ];
>      postInstall = old.postInstall + ''
>        mkdir -p "$out/share/man/man1"
> -      "$out/bin/cabal" man --raw > "$out/share/man/man1/cabal.1"

> My vote would be to just disable the man page generation if cross compiling. There is no good way to support this.

Even for `pkgsStatic` ? 
What about disabling when `canExecute` is false, which is what actually requires emulator shenanigans?
