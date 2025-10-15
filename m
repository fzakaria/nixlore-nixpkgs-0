From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2509.1 -> 2510
Date: Wed, 15 Oct 2025 16:25:57 +0000
Message-ID: <450537.rc2433255756@nixpkgs.nixlore.dev>
In-Reply-To: <450537.patch.8eb559de30f2@nixpkgs.nixlore.dev>
References: <450537@nixpkgs.nixlore.dev> <450537.patch.8eb559de30f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450537#discussion_r2433255756
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -44,6 +43,10 @@ let
>  
>    pkgsCross32 = pkgsCross.gnu32;
>    pkgsCross64 = pkgsCross.gnu64;
> +
> +  llvmPackages32 = pkgsCross32.buildPackages.llvmPackages;
> +  llvmPackages64 = pkgsCross64.buildPackages.llvmPackages;
> +

These changes that were required for pinning to llvmPackages_20 are useless now, right? We can clean it up to avoid bloating the diff with unnecessary changes.
