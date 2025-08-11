From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.threadscope: use wrapGAppsHook
Date: Mon, 11 Aug 2025 09:09:39 +0000
Message-ID: <428641.rc2266097909@nixpkgs.nixlore.dev>
In-Reply-To: <428641.rc2265913059@nixpkgs.nixlore.dev>
References: <428641@nixpkgs.nixlore.dev> <428641.rc2265913059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428641#discussion_r2266097909
X-GitHub-Login: TeofilC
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

done thanks!
