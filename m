From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{shiboken6{,-generator},pyside6}: enable strictDeps, structuredAttrs, fix cross
Date: Wed, 05 Aug 2026 16:53:12 +0000
Message-ID: <526288.rc3722442428@nixpkgs.nixlore.dev>
In-Reply-To: <526288.rc3721423296@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev> <526288.rc3721423296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288#discussion_r3722442428
X-GitHub-Login: SFrijters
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

Singling out `shiboken6-generator` for a moment (I assume the others will be similar; also `pyside6` depends on `shiboken6`, which depends on `shiboken6-generator`, so I can't test past the first breakage anyway), building `pkgsCross.aarch64-multiplatform.python3Packages.shiboken6-generator` (from `x86_64-linux`):

* On master: broken
* Adding `--qtpaths=${lib.getExe' python.pkgs.qt6.qtbase "qtpaths"}`: broken
* Adding `python.pkgs.qt6.qtbase` to `nativeBuildInputs`: broken
* Adding `--qtpaths=${lib.getExe' buildPackages.python3.pkgs.qt6.qtbase "qtpaths"}`: works.

The last option also still works for native `x86_64-linux`.
