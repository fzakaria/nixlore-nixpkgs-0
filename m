From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] websurfx: cleanup, websurfx: 1.24.47 -> 1.24.48
Date: Sat, 21 Feb 2026 07:34:40 +0000
Message-ID: <492663.rc2835946340@nixpkgs.nixlore.dev>
In-Reply-To: <492663.patch.3888c0f8fbb6@nixpkgs.nixlore.dev>
References: <492663@nixpkgs.nixlore.dev> <492663.patch.3888c0f8fbb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492663#discussion_r2835946340
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/websurfx/package.nix b/pkgs/by-name/we/websurfx/package.nix
> @@ -38,11 +32,12 @@ rustPlatform.buildRustPackage {
> [...]
> -
> -    cp -r websurfx $out/etc/xdg/
> -    cp -r public $out/opt/websurfx/
> +    cp -r websurfx $out/etc/xdg
> +    cp -r public $out/opt/websurfx
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

This is uneeded, this file already receives automatic updates, see https://github.com/NixOS/nixpkgs/pull/489518.
