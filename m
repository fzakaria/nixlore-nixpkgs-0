From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Tue, 28 Apr 2026 11:15:01 +0000
Message-ID: <509697.rc3153625780@nixpkgs.nixlore.dev>
In-Reply-To: <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3153625780
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -132,10 +137,13 @@ let
> [...]
>              ''
> -            (prev // (removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]))
> +            (prev // (builtins.removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]))
>          );
>  
> -      finalPackage = mkDerivationSimple overrideAttrs args;
> +      removeAttrs =
> +        attrsToRemove: makeDerivationExtensible (attrs: builtins.removeAttrs (rattrs attrs) attrsToRemove);


I previously managed to add a `devShell` attribute in this file [in ~1 line](https://github.com/NixOS/nixpkgs/pull/330822/changes#diff-282a02cc3871874f16401347d8fadc90d59d7ab11f6a99eaa5173c3867e1a160). Did I miss a requirement? Did something change?
