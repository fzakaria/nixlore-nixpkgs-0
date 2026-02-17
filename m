From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: use cmake helpers
Date: Tue, 17 Feb 2026 09:45:43 +0000
Message-ID: <490339.rc2815940908@nixpkgs.nixlore.dev>
In-Reply-To: <490339.rc2807667410@nixpkgs.nixlore.dev>
References: <490339@nixpkgs.nixlore.dev> <490339.rc2807667410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490339#discussion_r2815940908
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

But what I don't understand is why not run the tests then? In what scenario do you want the marginal extra certainty of building the tests but then choose not to run them?

It's not that specifically want to disable them. It's a pattern I have been using for the bits I maintain where typically you of course want to run the tests but there are cases where you want to temporarily disable them and when that happens you typically don't want to build them either.
