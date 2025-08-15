From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Fri, 15 Aug 2025 06:42:03 +0000
Message-ID: <433247.rc2278404262@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2278404262
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,228 @@
> [...]
> +    pythonSupport = true;
> +    mpiSupport = false;
> +  };
> +
> +  occt = opencascade-occtWithVtk.override {
> +    vtk = vtk';
> +  };
> +

How about setting the final goal of https://github.com/NixOS/nixpkgs/pull/433853 and https://github.com/NixOS/nixpkgs/pull/433252 to provide
```
opencascade-occt' = opencascade-occt.override {
    inherit vtk; # indeed the python3Packages.vtk here
    withVtk = true;
}
```
note opencascade-occt should not override the vtk attrs. i.e. no withOcct=false. Hence we can reuse binary of python3Packages.vtk.
