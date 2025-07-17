From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{21: init from 21.1.0-rc1,git: 21.0.0-unstable-2025-07-12 -> 22.0.0-unstable-2025-07-17}
Date: Thu, 17 Jul 2025 15:42:42 +0000
Message-ID: <426014.rc2213700916@nixpkgs.nixlore.dev>
In-Reply-To: <426014.r3030079457@nixpkgs.nixlore.dev>
References: <426014@nixpkgs.nixlore.dev> <426014.r3030079457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426014#discussion_r2213700916
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1187,7 +1187,19 @@ mapAliases {
>  
>    lixVersions = lixPackageSets.renamedDeprecatedLixVersions; # Added 2025-03-20, warning in ../tools/package-management/lix/default.nix
>  
> -  llvmPackages_git = (callPackages ../development/compilers/llvm { }).git;
> +  inherit
> +    (rec {
> +      llvmPackagesSet = callPackages ../development/compilers/llvm { };

A `let … in` would probably be clearer than `rec`, and then move `llvmPackages_git` out of the `inherit`?
