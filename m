From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 29 Oct 2026 22:47:55 +0000
Message-ID: <571896.rc4418701672@nixpkgs.nixlore.dev>
In-Reply-To: <571896.rc4415659384@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev> <571896.rc4415659384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#discussion_r4418701672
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

P.S. I still lean toward the file check, personally (at least for this first PR).

It feels simpler and handles OBS's CEF override without requiring a separate change in obs-studio. That said, I do see the benefit of using a version condition to catch unexpected changes earlier. So.. up to you.
