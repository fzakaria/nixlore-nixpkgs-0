From: "chudchudchud" <chudchudchud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: unresponsive on x86_64-linux
Date: Sun, 09 Aug 2026 12:51:00 +0000
Message-ID: <548480.c5231609920@nixpkgs.nixlore.dev>
In-Reply-To: <548480@nixpkgs.nixlore.dev>
References: <548480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548480#issuecomment-5231609920
X-GitHub-Login: chudchudchud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Workaround:
> 
> diff --git a/modules/home/dev.nix b/modules/home/dev.nix
> index 22b5218..8b64fde 100644
> --- a/modules/home/dev.nix
> +++ b/modules/home/dev.nix
> @@ -1,5 +1,21 @@
>  # Developer workstation home environment — dev CLIs, direnv, nix-index.
>  { config, inputs, lib, pkgs, ... }:
> +let
> +  rollingPkgs = import inputs.nixpkgs-rolling {
> +    system = pkgs.stdenv.hostPlatform.system;
> +    config.allowUnfree = true;
> +  };
> +  wrapJetBrains = package: package.overrideAttrs (old: {
> +    postFixup = (old.postFixup or "") + ''
> +      wrapProgram "$out/$pname/bin/$pname" --prefix LD_LIBRARY_PATH : ${rollingPkgs.lib.makeLibraryPath [
> +        rollingPkgs.libGL
> +        rollingPkgs.libx11
> +        rollingPkgs.fontconfig
> +        rollingPkgs.stdenv.cc.cc.lib
> +      ]}
> +    '';
> +  });
> +in
>  {
>    imports = [
>      inputs.nix-index-database.homeModules.nix-index
> @@ -196,13 +212,17 @@
>      heaptrack
>      hotspot
>      kdePackages.kcachegrind
> +
> +    # IDEs
> +    (wrapJetBrains rollingPkgs.jetbrains.clion)
> +    (wrapJetBrains rollingPkgs.jetbrains.idea)
>    ];

Thank you so much! Previously I was using FHS but it was pretty annoying, this work flawlessly :D
