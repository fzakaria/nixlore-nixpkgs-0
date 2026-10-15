From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Thu, 15 Oct 2026 17:27:26 +0000
Message-ID: <573155.rc4286181214@nixpkgs.nixlore.dev>
In-Reply-To: <573155.patch.ea2d659c95ca@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev> <573155.patch.ea2d659c95ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#discussion_r4286181214
X-GitHub-Login: nagy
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

> lib.optionalString finalAttrs.doCheck

I think this is already implicit by the `doCheck = true;` setting.
