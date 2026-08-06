From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{shiboken6{,-generator},pyside6}: enable strictDeps, structuredAttrs, fix cross
Date: Thu, 06 Aug 2026 18:30:35 +0000
Message-ID: <526288.rc3731131603@nixpkgs.nixlore.dev>
In-Reply-To: <526288.rc3721423296@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev> <526288.rc3721423296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288#discussion_r3731131603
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

In all three cases I set `strictDeps`, `structuredAttrs` and made only the change specified compared to master.

So for both your questions: `qtbase` was still in `buildInputs` as well.

Regardless, I have to go back to the drawing board: I was offloading the build to my server because my desktop is dying, but it has `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` enabled, and if I build it on the desktop anyway it actually doesn't work, but I hit the same error as on current master, related to `ninja` (it tries to use the `aarch64` version during the build).
