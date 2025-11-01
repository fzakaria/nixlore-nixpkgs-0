From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: custom remediation messages
Date: Sat, 01 Nov 2025 20:45:54 +0000
Message-ID: <456908.c3476798287@nixpkgs.nixlore.dev>
In-Reply-To: <456908@nixpkgs.nixlore.dev>
References: <456908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456908#issuecomment-3476798287
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> >        b) For `nixos-rebuild`, set
> >          { nixpkgs.config.cudaSupport = true; }
> >        in `configuration.nix`.
> > ```
> 
> As someone who uses this on her main system, this is an awful recommendation. This triggers massive rebuilds for packages that the user probably doesn't even want to use with CUDA.
> 
> This might be too big to add to the error message, but it's probably about time the wiki page about CUDA teaches users to make an overlay for using with the packages they want (instead of only mentioning nix shells), such as:
> 
> ```nix
>   nixpkgs.overlays = [
>     (final: prev: {
>       pkgsCu = import inputs.nixpkgs {  config.allowUnfree = config.nixpkgs.config.allowUnfree;  localSystem.system = final.stdenv.hostPlatform.system; localSystem.config = "${final.stdenv.hostPlatform.config}"; config.cudaSupport = true; config.cudaVersion = "12";};
>     })
>   ];
> ```
> 
> I could even make a PR adding something like that to the wiki page.
> 
> Not sure what the guidelines are for this kind of error messages, but maybe it could then link to the wiki page on the last line ("For more information check the wiki page: https://wiki.nixos.org/wiki/CUDA" or something)?
> 
> While I do have it [the other way around](https://github.com/LuNeder/nixos-config/blob/strawberry/common/common.nix#L15) in my config, this is honestly an awful experience and the only reason I have `nixpkgs.config.cudaSupport = true;` for the entire system on my PC is a non-nixed program that I couldn't get to run with cuda otherwise.

Have you checked the Nixpkgs docs for CUDA? Seems like what you want is covered by `pkgsCuda` and `cudaPackages.pkgs`.
