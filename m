From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 18:27:23 +0000
Message-ID: <511229.rc3107299840@nixpkgs.nixlore.dev>
In-Reply-To: <511229.rc3106696663@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.rc3106696663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3107299840
X-GitHub-Login: alexfmpe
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

Tried with `SDL2.dev`
```
configure: WARNING: unrecognized options: --with-compiler
checking for sdl-config... no
checking for sdl11-config... no
configure: error: *** SDL not found! Get SDL from www.libsdl.org.
If you already installed it, check it's in the path. If problem remains,
please send a mail to the address that appears in ./configure --version
indicating your platform, the version of configure script and the problem.
```
In particular
https://hackage.haskell.org/package/SDL-ttf
has been deprecated in favor of
https://hackage.haskell.org/package/sdl2-ttf
so I don't expect these to have been particularly updated for use with SDL2
