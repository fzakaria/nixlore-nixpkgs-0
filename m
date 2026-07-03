From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Fri, 03 Jul 2026 17:28:11 +0000
Message-ID: <498806.rc3521217645@nixpkgs.nixlore.dev>
In-Reply-To: <498806.rc3487601658@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.rc3487601658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3521217645
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -11,342 +11,345 @@
> [...]
> -    optionalString
> -    splitString
> -    ;
> -
> -  inherit (lib.attrsets) removeAttrs;
> +lib.extendMkDerivation {
> +  constructDrv = stdenv.mkDerivation;
> +  excludeDrvArgNames = [

Coming back to this, I was looking at adding the changes you suggested, but I ran into another problem: you can't get arguments from `finalAttrs` if they're not defined in the leaf derivation: eg. if you wrap an appimage but don't set `extraPreBwrapCmds`, evaluation will fail saying that finalAttrs doesn't have extraPreBwrapCmds, which makes sense since it's never put by anyone in the derivation's attributes.

A solution would be to do something like `${finalAttrs.extraPreBwrapCmds or extraPreBwrapCmds}` but that feels kind of cumbersome, especially since you'd have to write it for every parameter; the other option is to make buildFhsEnv inherit all the parameters in the derivation attributes.
