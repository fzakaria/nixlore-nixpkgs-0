From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: 6.13.2 -> 7.0.1
Date: Fri, 27 Nov 2026 15:11:26 +0000
Message-ID: <579758.rc4721003523@nixpkgs.nixlore.dev>
In-Reply-To: <579758.r6090086865@nixpkgs.nixlore.dev>
References: <579758@nixpkgs.nixlore.dev> <579758.r6090086865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579758#discussion_r4721003523
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
> @@ -100,10 +100,10 @@ stdenv.mkDerivation {
> [...]
>      patchelf --set-rpath "${rpath}" --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" ${buildType}/chrome-sandbox
>      patchelf --add-needed libudev.so --set-rpath "${rpath}" ${buildType}/libcef.so
> -    patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
> -    patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so
>      patchelf --set-rpath "${gl_rpath}" ${buildType}/libvk_swiftshader.so
>      patchelf --set-rpath "${gl_rpath}" ${buildType}/libvulkan.so.1
> +    [ -f ${buildType}/libEGL.so ] && patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
> +    [ -f ${buildType}/libGLESv2.so ] && patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so

#571896 also bumps cef-binary to 156 and handles these files with a version-based `withAngleLibs`, so a missing file fails the build instead of being skipped. This was requested in review there. I would drop this commit and build on #571896.
