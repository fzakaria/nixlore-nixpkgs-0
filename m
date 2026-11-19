From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 19 Nov 2026 16:27:40 +0000
Message-ID: <571896.rc4631770835@nixpkgs.nixlore.dev>
In-Reply-To: <571896.rc4415659384@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev> <571896.rc4415659384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#discussion_r4631770835
X-GitHub-Login: SuperSandro2000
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

> What if we put the two patchelf calls behind like say a `withAngleLibs` argument that defaults to lib.versionOlder version "152" with no file check and obs-studio setting withAngleLibs = true in its own commit.

I like that idea more. We want an hard error if anything regarding those files changes in the future.
