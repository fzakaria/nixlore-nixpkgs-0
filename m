From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-install: fix build when cross compiling
Date: Thu, 19 Feb 2026 10:37:21 +0000
Message-ID: <490936.rc2826964957@nixpkgs.nixlore.dev>
In-Reply-To: <490936.rc2811242410@nixpkgs.nixlore.dev>
References: <490936@nixpkgs.nixlore.dev> <490936.rc2811242410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490936#discussion_r2826964957
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1942,7 +1943,7 @@ builtins.intersectAttrs super {
>      ++ old.buildTools or [ ];
>      postInstall = old.postInstall + ''
>        mkdir -p "$out/share/man/man1"
> -      "$out/bin/cabal" man --raw > "$out/share/man/man1/cabal.1"

Cabal doesn't act as a build tool that generates a man page from source files here. Rather, it dumps its *own* documentation that is compiled in. Hence it is correct to use `$out/bin/cabal` (it just is an ill-conceived mechanism). In particular, cabal-install doesn't even depend on cabal-install at build time and if we would introduce this dependency, there would not be a guarantee that the output would be the same, i.e. running `cabal man` and `man cabal` would give different results.

My vote would be to just disable the man page generation if cross compiling. There is no good way to support this.
