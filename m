From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 29 Oct 2026 22:19:50 +0000
Message-ID: <571896.rc4418500516@nixpkgs.nixlore.dev>
In-Reply-To: <571896.rc4415659384@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev> <571896.rc4415659384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#discussion_r4418500516
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
> @@ -100,8 +100,12 @@ stdenv.mkDerivation {
> [...]
> -    patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
> -    patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so
> +    if [ -e ${buildType}/libEGL.so ]; then
> +      patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
> +    fi
> +    if [ -e ${buildType}/libGLESv2.so ]; then
> +      patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so
> +    fi

Thanks. One thing which bothers me about this is that a condition on version alone would stop patching obs-studio's CEF.

https://github.com/NixOS/nixpkgs/blob/0da35f0624d4ee58607eab34df434fec7c60d6e4/pkgs/applications/video/obs-studio/default.nix#L75-L97

`obs-studio` swaps in OBS's own CEF 6533 build through `overrideAttrs` and that build still ships libEGL.so and libGLESv2.so. `installPhase` is computed from cef-binary's version argument which overrideAttrs doesn't change (and lib.versionOlder "6533" "152" is false anyway).

Built that way, OBS's libEGL.so loses its RUNPATH and libGLESv2.so its libGL.so.1 and the build still succeeds and nothing would flag that.

What if we put the two patchelf calls behind like say a `withAngleLibs` argument that defaults to lib.versionOlder version "152" with no file check and obs-studio setting withAngleLibs = true in its own commit.

A version before 152 whose archive lacks the libraries then fails the build. Built on x86_64-linux, the default 151.3.16, OBS's 6533 and the versions jcef, bolt-launcher and linux-wallpaperengine pin come out with the same nix hash path as on master and 156.0.7 builds.

152 is the cutoff because CEF dropped the libraries from 152.0.9 and 154.0.26 on. The earlier 152 and 154 archives still have them but only as stubs Chromium hasn't loaded since ANGLE moved into libcef.so in 151, leaving them unpatched there is harmless.

 Does that work for you?
