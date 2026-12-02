From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vertical-canvas: modernise plugin
Date: Wed, 02 Dec 2026 16:10:25 +0000
Message-ID: <596557.rc4772553910@nixpkgs.nixlore.dev>
In-Reply-To: <596557.patch.5a4204cddee3@nixpkgs.nixlore.dev>
References: <596557@nixpkgs.nixlore.dev> <596557.patch.5a4204cddee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596557#discussion_r4772553910
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
> @@ -28,8 +32,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    cmakeFlags = [
> -    "-DBUILD_OUT_OF_TREE=On"
> -    ''-DCMAKE_CXX_FLAGS="-Wno-error=deprecated-declarations"''
> +    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
> +    (lib.cmakeFeature "CMAKE_CXX_FLAGS=" "-Wno-error=deprecated-declarations")

```suggestion
    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=deprecated-declarations")
```
