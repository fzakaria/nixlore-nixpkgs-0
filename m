From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Sun, 27 Sep 2026 13:55:38 +0000
Message-ID: <541907.rc4115600163@nixpkgs.nixlore.dev>
In-Reply-To: <541907.patch.5a4b81602a89@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev> <541907.patch.5a4b81602a89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#discussion_r4115600163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -158,6 +167,10 @@ stdenv'.mkDerivation (finalAttrs: {
>    + (lib.optionalString rocmSupport ''
>      substituteInPlace extern/hipew/src/hipew.c --replace-fail '"/opt/rocm/hip/lib/libamdhip64.so.${lib.versions.major rocmPackages.clr.version}"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
>      substituteInPlace extern/hipew/src/hipew.c --replace-fail '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'

```suggestion
    substituteInPlace extern/hipew/src/hipew.c \
      --replace-fail '"/opt/rocm/hip/lib/libamdhip64.so.${lib.versions.major rocmPackages.clr.version}"' '"${rocmPackages.clr}/lib/libamdhip64.so"' \
      --replace-fail '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
```
