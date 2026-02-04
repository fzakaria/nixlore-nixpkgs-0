From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:24:32 +0000
Message-ID: <487045.rc2766039185@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2766015811@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2766015811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766039185
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -66,25 +70,74 @@ in
> [...]
>                    with config.hardware.graphics;
> -                  if pkgs.stdenv.hostPlatform.is64bit then
> +                  if libPkgs.stdenv.hostPlatform.is64bit then
>                      [ package ] ++ extraPackages
>                    else
>                      [ package32 ] ++ extraPackages32;
> +                millenniumLibs = lib.optionals cfg.millennium.enable [
> +                  pkgs.millennium

The Problem here was that millennium-frontend wouldn't build if not for using the original pkgs, most likely due to millennium-32 messing with the environment in some way, making millennium-frontend get 32 bit dependencies, this was the only way to fix it in my testing
