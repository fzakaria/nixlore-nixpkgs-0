From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 20:44:43 +0000
Message-ID: <511229.rc3107482604@nixpkgs.nixlore.dev>
In-Reply-To: <511229.rc3106696663@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.rc3106696663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3107482604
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

Huuuuh, `SDL.out` then? 
``` 
nix-repl> builtins.all (d: d == SDL) [SDL.out (lib.getBin SDL) (lib.getDev SDL) (lib.getLib SDL) ]
true
```

```
$ ls $(nix-build -A SDL)
bin  include  lib  nix-support  share

$ tree $(nix-build -A SDL) | head -n 3
/nix/store/jdz5423kh27zkwbk4fyjpvgqslbi6i4k-SDL_compat-1.2.76
├── bin
│   └── sdl-config
```
