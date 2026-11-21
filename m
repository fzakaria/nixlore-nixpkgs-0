From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Sat, 21 Nov 2026 19:55:53 +0000
Message-ID: <571896.rc4654686900@nixpkgs.nixlore.dev>
In-Reply-To: <571896.rc4415659384@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev> <571896.rc4415659384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#discussion_r4654686900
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

Done. The two patchelf calls are now behind `withAngleLibs ? lib.versionOlder version "152"` with no file check and obs-studio sets `withAngleLibs = true` in its own commit since its CEF 6533 still ships both libraries.
