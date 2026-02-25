From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceres-solver: 2.1.0 -> 2.2.0, python3Packages.opensfm: update, cleanup
Date: Wed, 25 Feb 2026 16:01:13 +0000
Message-ID: <489592.rc2853917804@nixpkgs.nixlore.dev>
In-Reply-To: <489592.patch.2ea79917df87@nixpkgs.nixlore.dev>
References: <489592@nixpkgs.nixlore.dev> <489592.patch.2ea79917df87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489592#discussion_r2853917804
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -69,82 +57,92 @@ buildPythonPackage rec {
> [...]
>  
> -  dontUseCmakeBuildDir = true;
> -  cmakeFlags = [
> -    "-Bcmake_build"
> -    "-Sopensfm/src"
> -  ];
> +  dontUseCmakeConfigure = true;
> +


```suggestion
  dontUseCmakeConfigure = true;
  
  cmakeFlags = [
    # we only do pytest, no ctest
    (lib.cmakeBool "OPENSFM_BUILD_TESTS" false)
    # upstream ceres-solver should set glog macro in their cmake config file
    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DGLOG_USE_GLOG_EXPORT")
  ];
```
