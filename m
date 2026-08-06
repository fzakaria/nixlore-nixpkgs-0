From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{shiboken6{,-generator},pyside6}: enable strictDeps, structuredAttrs, fix cross
Date: Thu, 06 Aug 2026 15:01:54 +0000
Message-ID: <526288.rc3729927559@nixpkgs.nixlore.dev>
In-Reply-To: <526288.rc3721423296@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev> <526288.rc3721423296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288#discussion_r3729927559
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

> * On master: broken
> * Adding `--qtpaths=${lib.getExe' python.pkgs.qt6.qtbase "qtpaths"}`: broken
> * Adding `python.pkgs.qt6.qtbase` to `nativeBuildInputs`: broken
> * Adding `--qtpaths=${lib.getExe' buildPackages.python3.pkgs.qt6.qtbase "qtpaths"}`: works.

Thanks for the thorough investigation! Questions:

1. In the last test, did you have `python.pkgs.qt6.qtbase` in `buildInputs` in addition to `--qtpaths=${lib.getExe' buildPackages.python3.pkgs.qt6.qtbase "qtpaths"}`?
2. In the 2nd to last test, did you added `python.pkgs.qt6.qtbase` only to `nativeBuildInputs` and not in `buildInputs`? Or did you try to add it to both?
