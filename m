From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.threadscope: use wrapGAppsHook
Date: Mon, 11 Aug 2025 07:37:03 +0000
Message-ID: <428641.rc2265913059@nixpkgs.nixlore.dev>
In-Reply-To: <428641.patch.cc8e0406f1db@nixpkgs.nixlore.dev>
References: <428641@nixpkgs.nixlore.dev> <428641.patch.cc8e0406f1db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428641#discussion_r2265913059
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -155,7 +155,13 @@ builtins.intersectAttrs super {
> [...]
>    streamly-zip = super.streamly-zip.override { zip = pkgs.libzip; };
>  
> -  threadscope = enableSeparateBinOutput super.threadscope;
> +  # Requires wrapGAppsHook otherwise we get: https://github.com/haskell/ThreadScope/issues/143
> +  # We cannot use enableSeparateBinOutput here since it doesn't work with wrapGAppsHook
> +  threadscope = (
> +    overrideCabal (drv: {
> +      executableSystemDepends = (drv.executableSystemDepends or [ ]) ++ [ pkgs.wrapGAppsHook3 ];

I think this should be `executableToolDepends`, which is a `nativeBuildInputs`.
