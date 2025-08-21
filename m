From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pybind11: catch -> catch2
Date: Thu, 21 Aug 2025 12:15:40 +0000
Message-ID: <431558.rc2290867744@nixpkgs.nixlore.dev>
In-Reply-To: <431558.patch.9378e3a8abbb@nixpkgs.nixlore.dev>
References: <431558@nixpkgs.nixlore.dev> <431558.patch.9378e3a8abbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431558#discussion_r2290867744
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -99,6 +100,10 @@ buildPythonPackage rec {
>      "test_cross_module_exception_translator"
>    ];
>  
> +  postInstallCheck = ''
> +    make cpptest

not sure whether we should try to respect `$NIX_BUILD_CORES` here. `buildPythonPackage` does not support `checkTarget` (which would be the correct thing here), because python does not run regular `checkPhase` at all. Python also does not support `finalAttrs.finalPackage.enableParallelChecking`, so doing a `${lib.optionalString finalAttrs.finalPackage.enableParallelChecking "-j $NIX_BUILD_CORES"}` is not possible either. The tests are quick to build and run, and our tooling is lacking, so this is probably fine as-is.
