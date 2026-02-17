From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: use cmake helpers
Date: Tue, 17 Feb 2026 19:31:57 +0000
Message-ID: <490339.rc2818719591@nixpkgs.nixlore.dev>
In-Reply-To: <490339.rc2807667410@nixpkgs.nixlore.dev>
References: <490339@nixpkgs.nixlore.dev> <490339.rc2807667410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490339#discussion_r2818719591
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
> @@ -83,20 +83,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    cmakeFlags = [
> -    "-DQT_PACKAGE_PREFIX=Qt${lib.versions.major kdePackages.qtbase.version}"
> -    "-DKF_PACKAGE_PREFIX=KF${lib.versions.major kdePackages.qtbase.version}"
> -    "-DBUILD_TESTING=ON"
> +    (lib.cmakeFeature "QT_PACKAGE_PREFIX" "Qt${lib.versions.major kdePackages.qtbase.version}")
> +    (lib.cmakeFeature "KF_PACKAGE_PREFIX" "KF${lib.versions.major kdePackages.qtbase.version}")
> +    (lib.cmakeBool "BUILD_TESTING" (finalAttrs.doCheck or false))

Nothing to apologize for. These types of conversations add value all around and what we need to build a better product! Thanks for merging!
