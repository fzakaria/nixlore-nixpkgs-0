From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frigate: 0.15.2 -> 0.16.0
Date: Tue, 19 Aug 2025 18:14:29 +0000
Message-ID: <434881.rc2285984643@nixpkgs.nixlore.dev>
In-Reply-To: <434881.patch.932a20ef923f@nixpkgs.nixlore.dev>
References: <434881@nixpkgs.nixlore.dev> <434881.patch.932a20ef923f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434881#discussion_r2285984643
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -195,9 +197,11 @@ in
>  
>      checkConfig = mkOption {
>        type = bool;
> -      default = pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform;
> -      defaultText = literalExpression ''
> +      default =
>          pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform
> +        && (!pkgs.stdenv.hostPlatform.isAarch64);

Any reason why aarch64 is not allowed here?
