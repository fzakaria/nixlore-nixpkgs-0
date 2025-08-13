From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 04:02:19 +0000
Message-ID: <433247.rc2272011833@nixpkgs.nixlore.dev>
In-Reply-To: <433247.r3113850173@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.r3113850173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2272011833
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -51,8 +58,19 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DUSE_RAPIDJSON=ON"
> +  ]
> +  # BUILD_RELEASE_DISABLE_EXCEPTIONS is ON by default
> +  ++ lib.optional enableExceptions "-DBUILD_RELEASE_DISABLE_EXCEPTIONS=OFF"
> +  ++ lib.optionals withVtk [
> +    (lib.cmakeBool "USE_VTK" true)
> +    (lib.cmakeFeature "3RDPARTY_VTK_LIBRARY_DIR" "${vtkWithoutOcct}/lib")
> +    (lib.cmakeFeature "3RDPARTY_VTK_INCLUDE_DIR" "${vtkWithoutOcct}/include/vtk")

```suggestion
    (lib.cmakeFeature "3RDPARTY_VTK_LIBRARY_DIR" "${lib.getLib vtkWithoutOcct}/lib")
    (lib.cmakeFeature "3RDPARTY_VTK_INCLUDE_DIR" "${lib.getDev vtkWithoutOcct}/include/vtk")
```
