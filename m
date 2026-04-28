From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Tue, 28 Apr 2026 11:49:14 +0000
Message-ID: <509697.rc3153841035@nixpkgs.nixlore.dev>
In-Reply-To: <509697.rc3153660406@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.rc3153660406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3153841035
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -922,7 +930,12 @@ let
>            }
>          );
>  
> -        inherit passthru overrideAttrs;
> +        devShell = stdenvDevShell {
> +          # TODO bring `finalPackage` into scope here.
> +          drv = overrideAttrs (o: { });

I think it would be great to not have to pass the whole package, but by not doing so I think we miss out on the opportunity to use the more efficient stdenv overrideAttrs instead of the less efficient `derivation (drv.drvAttrs // something)` trick from `overrideDerivation`. If you think that's an acceptable tradeoff to simplify the code, I can rework it.
