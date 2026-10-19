From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: validate generated configuration
Date: Mon, 19 Oct 2026 16:39:04 +0000
Message-ID: <521064.rc4316350815@nixpkgs.nixlore.dev>
In-Reply-To: <521064.patch.0c1545606d66@nixpkgs.nixlore.dev>
References: <521064@nixpkgs.nixlore.dev> <521064.patch.0c1545606d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521064#discussion_r4316350815
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -58,8 +58,17 @@ let
> [...]
>  
> -  cfgFile = iniFmt.generate "config.ini" { globalSection = finalConfig; };
> -
> +  cfgFile =
> +    let
> +      origCfgFile = iniFmt.generate "config.ini" { globalSection = finalConfig; };
> +    in
> +    pkgs.runCommandLocal "validated-config.ini" { } ''

Very very nit but I would prefer this to be `unvalidated-config.ini` and `config.ini` instead to preserve the existing derivation name.
