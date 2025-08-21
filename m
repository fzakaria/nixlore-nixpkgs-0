From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Thu, 21 Aug 2025 02:10:39 +0000
Message-ID: <435382.rc2289691280@nixpkgs.nixlore.dev>
In-Reply-To: <435382.patch.ecaa14186f2d@nixpkgs.nixlore.dev>
References: <435382@nixpkgs.nixlore.dev> <435382.patch.ecaa14186f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435382#discussion_r2289691280
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -175,7 +192,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optional (!(isNull qtPackages)) qtPackages.qttools
>    ++ lib.optional mpiSupport mpi
> -  ++ lib.optional pythonSupport tk;
> +  ++ lib.optional pythonSupport tk
> +  ++ lib.optional enableVtkDicom [ (gdcm.override { enableVTK = false; }) ];

use `(gdcm.override { enableVTK = false; })` and put it in buildInputs
