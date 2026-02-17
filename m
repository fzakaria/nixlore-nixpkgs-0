From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: use cmake helpers
Date: Tue, 17 Feb 2026 10:45:19 +0000
Message-ID: <490339.rc2816310069@nixpkgs.nixlore.dev>
In-Reply-To: <490339.rc2807667410@nixpkgs.nixlore.dev>
References: <490339@nixpkgs.nixlore.dev> <490339.rc2807667410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490339#discussion_r2816310069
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

Actually, I realized yesterday that in principle for tests to compile, the `checkInputs` must be available, and if `doCheck == false`, the `checkInputs` won't be available for build, so the pattern you are using is more correct.

So, all is good and sorry for holding this PR for 2 days too many :).
