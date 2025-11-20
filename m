From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fix build
Date: Thu, 20 Nov 2025 14:35:37 +0000
Message-ID: <463209.rc2546306336@nixpkgs.nixlore.dev>
In-Reply-To: <463209.rc2545643445@nixpkgs.nixlore.dev>
References: <463209@nixpkgs.nixlore.dev> <463209.rc2545643445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463209#discussion_r2546306336
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -16,33 +16,30 @@
> [...]
> -  rev = "a1be5a7bece7af43ebd76910eb0020c1cf3c0798";
> -in
> -
> -rustPlatform.buildRustPackage {
> -  pname = "veloren";
> -  inherit version;
> +  # https://gitlab.com/api/v4/projects/10174980/repository/tags/nightly
> +  version = "0-unstable-2025-11-16";

This package also provides value by compiling the game instead of just fetching its pre-compiled binary.

Given the fact that compiling recent versions is considerably simpler and eliminates the need for downstream patches, I think this is a compromise worth doing, especially considering that this is a multiplayer focused game, so people usually want to play the latest versions anyway
