From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Thu, 21 Aug 2025 02:10:36 +0000
Message-ID: <435382.rc2289691202@nixpkgs.nixlore.dev>
In-Reply-To: <435382.patch.ecaa14186f2d@nixpkgs.nixlore.dev>
References: <435382@nixpkgs.nixlore.dev> <435382.patch.ecaa14186f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435382#discussion_r2289691202
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -136,6 +139,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        tag = "v0.8.17";
> +        hash = "sha256-1lI2qsV4gymWqjeouEHZ5FRlmlh9vimH7J5rzA+eOds=";
> +      };
> +    in
> +    lib.optionalString enableVtkDicom ''
> +      cp -r ${vtk-dicom} ./Remote/vtkDICOM
> +      chmod -R +w ./Remote/vtkDICOM
> +    '';

```suggestion
    ''
      cp --no-preserve=mode -r ${vtk-dicom} ./Remote/vtkDICOM
    '';
```
