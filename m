From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1.4 -> 26.3
Date: Wed, 09 Dec 2026 21:38:38 +0000
Message-ID: <597281.rc4864040313@nixpkgs.nixlore.dev>
In-Reply-To: <597281.patch.e28d9c7eb6bf@nixpkgs.nixlore.dev>
References: <597281@nixpkgs.nixlore.dev> <597281.patch.e28d9c7eb6bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597281#discussion_r4864040313
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -125,6 +119,7 @@ freecad-utils.makeCustomizable (
>        "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
>        (lib.cmakeBool "BUILD_DRAWING" true)
>        (lib.cmakeBool "BUILD_FLAT_MESH" true)
> +      (lib.cmakeBool "ENABLE_DEVELOPER_TESTS" false)
>        (lib.cmakeBool "INSTALL_TO_SITEPACKAGES" false)
>        (lib.cmakeBool "FREECAD_USE_PYBIND11" true)
>        (lib.cmakeBool "BUILD_QT5" false)

```suggestion
      (lib.cmakeBool "BUILD_QT5" false)
      (lib.cmakeBool "FREECAD_USE_EXTERNAL_COIN_PIVY" true)
```
FreeCAD 26.3 seems to default to using the vendored coin3d/pivy sources. We really should be building with nixpkgs coin/pivy if at all possible. It cuts almost 1000 C objects from the compile load, and allows us to control these from nixpkgs. I started a build with this one line change to make sure it actually works, but it does pass configure at least.

https://github.com/user-attachments/assets/1bdbe4fb-d8b2-4ecf-839d-af654a92c7ee
