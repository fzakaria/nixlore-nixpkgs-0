From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/lix: init
Date: Wed, 24 Sep 2025 22:54:36 +0000
Message-ID: <445223.c3330956515@nixpkgs.nixlore.dev>
In-Reply-To: <445223@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223#issuecomment-3330956515
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In terms of wanting to avoid duplication, here's an omega hack which avoids the infrec issue caused by `makeScopeWithSplicing'`:
> 
> ```nix
> {
>   nixpkgs.overlays = [(final: prev: {
>     nix = final.lixPackageSets.latest.lix;
> 
>     inherit (final.lixPackageSets.latest)
>       nixpkgs-review
>       nix-direnv
>       nix-fast-build
>       nix-serve-ng
>       colmena
>       ;
> 
>     lixPackageSets = prev.lixPackageSets.override {
>       inherit (prev)
>         nixpkgs-review
>         nix-direnv
>         nix-fast-build
>         nix-serve-ng
>         colmena
>         ;
>     };
>   })];
> }
> ```
> 
> Skipped out from adding `nix-update` since my local Nixpkgs revision is a little old and doesn't seem to have it.
> 
> It's beautiful and ugly at the same time, and I think for all intents and purposes having a common `overlay.nix` or equivalent file would probably be a better idea, but it works. I'll probably throw this into my own config just for convenience's sake, at least until this module gets pushed.

Hmm, good idea. I wonder if we could simply expose a function called `overlayPackages` in `lixPackageSets.$VERSION` and then you could simply call the function, pass prev final and then re-override `lixPackageSets` with the result of that overlay somehow.
