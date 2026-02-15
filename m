From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: use cmake helpers
Date: Sun, 15 Feb 2026 09:21:30 +0000
Message-ID: <490339.rc2808889440@nixpkgs.nixlore.dev>
In-Reply-To: <490339.rc2807667410@nixpkgs.nixlore.dev>
References: <490339@nixpkgs.nixlore.dev> <490339.rc2807667410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490339#discussion_r2808889440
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

> What would be the point of building the tests but not running them?

As I said, it is a minor reassurance that can be performed even when e.g cross compiling.

> An alternative solution is to do `(finalAttrs.doCheck or true)`. This way when tests are explicitly disabled, they will not be built either.

Are you wishing to disable the tests in an overlay or something?
