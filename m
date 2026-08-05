From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{shiboken6{,-generator},pyside6}: enable strictDeps, structuredAttrs, fix cross
Date: Wed, 05 Aug 2026 14:31:04 +0000
Message-ID: <526288.rc3721423296@nixpkgs.nixlore.dev>
In-Reply-To: <526288.patch.0f922c3ea6f3@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev> <526288.patch.0f922c3ea6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288#discussion_r3721423296
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -119,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      cd ../../..
>      chmod +w .
> -    ${python.pythonOnBuildForHost.interpreter} setup.py egg_info --build-type=pyside6
> +    ${python.pythonOnBuildForHost.interpreter} setup.py egg_info --build-type=pyside6 --qtpaths=${lib.getExe' python.pkgs.qt6.qtbase "qtpaths"}

This is not equivalent for what you had before with `qtbase` present in `nativeBuildInputs`, and actually I'm pretty sure that neither this or the previous version of the PR was fully correct. If you need to make the build use a `buildPlatform`'s executable like this `qtpaths`, you need to use here the package `buildPackages.python.pkgs.qt6.qtbase`, and here because we are inside a Python package defined with Python's `callPackage`, I'd simply put `python.pkgs.qt6.qtbase` in `nativeBuildInputs`, with a comment saying it is needed for `qtpaths` executable needed during build.

It may very well be that you'd still need to keep `qtbase` in `buildInputs` too - for linking to the shared objects there or something. I'm not sure what is the `qtpaths` executable is used for, but I suspect the changes here will break cross compilation of this package. @SFrijters do you think you could check on branch `master` if cross compilation is working for either of these packages?
