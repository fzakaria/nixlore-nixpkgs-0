From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Fri, 15 Aug 2025 00:52:46 +0000
Message-ID: <433252.rc2278019625@nixpkgs.nixlore.dev>
In-Reply-To: <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2278019625
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -49,10 +54,19 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DUSE_RAPIDJSON=ON"
> +  ]
> +  ++ lib.optionals withVtk [
> +    (lib.cmakeBool "USE_VTK" true)
> +    (lib.cmakeFeature "3RDPARTY_VTK_INCLUDE_DIR" "${lib.getDev vtk'}/include/vtk")
> +  ];
> +
> +  passthru = lib.optionalAttrs withVtk { vtk = vtk'; };

Let's use vtk directly and remove passthru.vtk
