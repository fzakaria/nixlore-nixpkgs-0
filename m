From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Wed, 13 Aug 2025 12:34:08 +0000
Message-ID: <433252.rc2273318467@nixpkgs.nixlore.dev>
In-Reply-To: <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2273318467
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -51,8 +58,19 @@ stdenv.mkDerivation rec {
> [...]
> +  ]
> +  # BUILD_RELEASE_DISABLE_EXCEPTIONS is ON by default
> +  ++ lib.optional enableExceptions "-DBUILD_RELEASE_DISABLE_EXCEPTIONS=OFF"
> +  ++ lib.optionals withVtk [
> +    (lib.cmakeBool "USE_VTK" true)
> +    (lib.cmakeFeature "3RDPARTY_VTK_LIBRARY_DIR" "${lib.getLib vtkWithoutOcct}/lib")
> +    (lib.cmakeFeature "3RDPARTY_VTK_INCLUDE_DIR" "${lib.getDev vtkWithoutOcct}/include/vtk")
> +  ];

setting 3RDPARTY_VTK_LIBRARY_DIR is redundant
