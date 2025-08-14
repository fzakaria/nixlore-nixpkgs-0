From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Thu, 14 Aug 2025 05:21:41 +0000
Message-ID: <433252.rc2275462054@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2273330636@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2273330636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2275462054
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -51,8 +58,19 @@ stdenv.mkDerivation rec {
>      rapidjson
>    ];
>  
> +  propagatedBuildInputs = lib.optional withVtk vtkWithoutOcct;

I tried put vtkWithoutOcct in buildInputs and valid the OpenCASCADEcmake.config module by testers.hasCmakeConfigModules, passed. Occt does not propagate vtkWithoutOcct.
