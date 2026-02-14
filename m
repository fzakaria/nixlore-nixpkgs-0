From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: use cmake helpers
Date: Sat, 14 Feb 2026 16:39:39 +0000
Message-ID: <490339.rc2807667410@nixpkgs.nixlore.dev>
In-Reply-To: <490339.patch.77d568e85e58@nixpkgs.nixlore.dev>
References: <490339@nixpkgs.nixlore.dev> <490339.patch.77d568e85e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490339#discussion_r2807667410
X-GitHub-Login: doronbehar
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

I personally prefer to always build tests, as that's a reassurance that everything is OK with the package. `doCheck` Will still control whether we run the tests or not.
