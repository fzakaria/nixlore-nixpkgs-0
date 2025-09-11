From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcx: 2025.08.17 -> 2025.09.10
Date: Thu, 11 Sep 2025 06:35:58 +0000
Message-ID: <441739.rc2338870364@nixpkgs.nixlore.dev>
In-Reply-To: <441739.rc2338054035@nixpkgs.nixlore.dev>
References: <441739@nixpkgs.nixlore.dev> <441739.rc2338054035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441739#discussion_r2338870364
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
> @@ -61,21 +61,23 @@ buildNpmPackage {
> [...]
>      runHook preInstall
>  
>      mkdir -p "$out/share/vrcx"
>      cp -r build/*-unpacked/resources "$out/share/vrcx/"
> -    mkdir -p $out/share/vrcx/resources/app.asar.unpacked/build
> -    cp -r ${backend} "$out/share/vrcx/resources/app.asar.unpacked/build/Electron"
> +    mkdir -p "$out/share/vrcx/resources/app.asar.unpacked/build/Electron"
> +    cp -r ${backend}/build/Electron/* "$out/share/vrcx/resources/app.asar.unpacked/build/Electron/"

For some reason electron was not able to find `VRCX-Electron.cjs`, looking into it i noticed we copied the derivation itself rather than the contents which caused `share/vrcx/resources/app.asar.unpacked/build/Electron/VRCX-Electron.cjs` to not be found since it was in an extra sub folder. this fixes that while also just being a bit more verbose
