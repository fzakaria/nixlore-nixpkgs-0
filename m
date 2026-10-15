From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Thu, 15 Oct 2026 17:45:56 +0000
Message-ID: <573155.rc4286361542@nixpkgs.nixlore.dev>
In-Reply-To: <573155.rc4286181214@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev> <573155.rc4286181214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#discussion_r4286361542
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
> @@ -48,26 +81,54 @@ in
> [...]
> +      cp -r . $build
> +
>        runHook postBuild
>      '';
>  
> +    doCheck = true;
> +
> +    checkPhase = lib.optionalString finalAttrs.doCheck ''

Ah, I guess it should be possible in theory  due to laziness, but apparently `stdenv` always realizes `checkPhase` even when `doCheck = false` (the infinite recursion definitely happens).
