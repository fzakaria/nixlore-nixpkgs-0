From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: don't use external interpreter by default in ghcjs
Date: Sat, 14 Feb 2026 04:39:11 +0000
Message-ID: <490294.rc2806981716@nixpkgs.nixlore.dev>
In-Reply-To: <490294.patch.1cb5e9f63508@nixpkgs.nixlore.dev>
References: <490294@nixpkgs.nixlore.dev> <490294.patch.1cb5e9f63508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490294#discussion_r2806981716
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -259,7 +259,7 @@ in
>    # this metadata is far from complete in nixpkgs.
>    __onlyPropagateKnownPkgConfigModules ? false,
>  
> -  enableExternalInterpreter ? isCross && crossSupport.canProxyTH,
> +  enableExternalInterpreter ? isCross && crossSupport.canProxyTH && !stdenv.hostPlatform.isGhcjs,

I assume JS backend (and WASM backend) already does this itself somehow, in which case `enableExternalInterpreter` might be a misleading name. Can it actually be disabled for ghcjs? 
Should we rename to `iservProxyExternalInterpreter` or so?
