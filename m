From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: remove with lib
Date: Sat, 01 Nov 2025 17:18:34 +0000
Message-ID: <446700.c3476571574@nixpkgs.nixlore.dev>
In-Reply-To: <446700@nixpkgs.nixlore.dev>
References: <446700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446700#issuecomment-3476571574
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you consider `inhert (lib) ...` instead? I gave it a quick try on uni-sync.nix and the diff is _much_ nicer:
> 
> ```
> [11:04:59]-[~/c/g/n/nixpkgs]-[manny@zennix]
> jj diff
> diff --git a/nixos/modules/hardware/uni-sync.nix b/nixos/modules/hardware/uni-sync.nix
> index 2fc9377256..0512b4d6bc 100644
> --- a/nixos/modules/hardware/uni-sync.nix
> +++ b/nixos/modules/hardware/uni-sync.nix
> @@ -4,9 +4,17 @@
>    pkgs,
>    ...
>  }:
> -with lib;
>  let
>    cfg = config.hardware.uni-sync;
> +  inherit (lib)
> +    literalExpression
> +    maintainers
> +    mkEnableOption
> +    mkIf
> +    mkOption
> +    mkPackageOption
> +    types
> +    ;
>  in
>  {
>    meta.maintainers = with maintainers; [ yunfachi ];
> [11:05:04]-[~/c/g/n/nixpkgs]-[manny@zennix]
> nil diagnostics nixos/modules/hardware/uni-sync.nix
> [--:--:--]-[~/c/g/n/nixpkgs]-[manny@zennix]
> ```
> 
> Its not super obvious but in the page @AndersonTorres links to in #208242 this is shown as the alternative in the tip.

Yes, that is an option, but i really don't like it due to the fact that i can not determine if it's a builtin or if its coming from lib. But i did do it for "lib.types" in some places
