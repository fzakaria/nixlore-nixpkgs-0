From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cargo-codspeed: 3.0.5 -> 4.2.0, modernize, adopt
Date: Sat, 03 Jan 2026 23:34:09 +0000
Message-ID: <476212.rc2659211730@nixpkgs.nixlore.dev>
In-Reply-To: <476212.rc2659196322@nixpkgs.nixlore.dev>
References: <476212@nixpkgs.nixlore.dev> <476212.rc2659196322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476212#discussion_r2659211730
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-codspeed/package.nix b/pkgs/by-name/ca/cargo-codspeed/package.nix
> @@ -35,25 +35,28 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    cargoBuildFlags = [ "-p=cargo-codspeed" ];
> -  cargoTestFlags = cargoBuildFlags;
> +  cargoTestFlags = finalAttrs.cargoBuildFlags;
>    checkFlags = [
>      # requires an extra dependency, blit
>      "--skip=test_package_in_deps_build"
> +    "--skip=test_cargo_config_rustflags"

I forgot about this. Will fix it :+1:
