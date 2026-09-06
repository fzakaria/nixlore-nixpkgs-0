From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callCabal2nix: support newer cabal-version
Date: Sun, 06 Sep 2026 09:30:59 +0000
Message-ID: <559554.rc3943550686@nixpkgs.nixlore.dev>
In-Reply-To: <559554.patch.1cadbc70fc56@nixpkgs.nixlore.dev>
References: <559554@nixpkgs.nixlore.dev> <559554.patch.1cadbc70fc56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559554#discussion_r3943550686
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -192,7 +192,7 @@ let
>      in
>      buildPackages.runCommand "cabal2nix-${name}"
>        {
> -        nativeBuildInputs = [ buildPackages.cabal2nix-unwrapped ];
> +        nativeBuildInputs = [ buildPackages.haskellPackages.cabal2nix-unstable ];

Hm, one problem is that `cabal2nix-unstable` is “wrapped”, i.e. pulls in `nix-prefetch-*` during IFD which is annoying since this is a significant, but unnecessary closure size increase during IFD.
