From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libbladeRF,uhd}: fix darwin-aarch64 builds
Date: Tue, 04 Nov 2025 07:02:19 +0000
Message-ID: <457704.rc2488935087@nixpkgs.nixlore.dev>
In-Reply-To: <457704.patch.e2914ffd33b6@nixpkgs.nixlore.dev>
References: <457704@nixpkgs.nixlore.dev> <457704.patch.e2914ffd33b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457704#discussion_r2488935087
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
> @@ -32,13 +32,21 @@
> [...]
> +  llvmPackages_20,
>  }:
>  
>  let
>    inherit (lib) optionals cmakeBool;
> +  mkDerivation =
> +    (
> +      if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then

This PR is still missing an attempt to discuss the failures with upstream.
