From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 16:05:38 +0000
Message-ID: <511229.rc3107107295@nixpkgs.nixlore.dev>
In-Reply-To: <511229.rc3106696663@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.rc3106696663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3107107295
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -784,10 +788,21 @@ builtins.intersectAttrs super {
>    # The cabal files for these libraries do not list the required system dependencies.
>    libjwt-typed = addExtraLibrary pkgs.libjwt super.libjwt-typed;
>    miniball = addExtraLibrary pkgs.miniball super.miniball;
> -  SDL-image = addExtraLibrary pkgs.SDL super.SDL-image;
> -  SDL-ttf = addExtraLibrary pkgs.SDL super.SDL-ttf;
> -  SDL-mixer = addExtraLibrary pkgs.SDL super.SDL-mixer;
> -  SDL-gfx = addExtraLibrary pkgs.SDL super.SDL-gfx;
> +  SDL = addBuildTool pkgs.buildPackages.SDL super.SDL;

Sure it needs `SDL` and not `SDL2`? `SDL2.dev` exists.
