From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 02 Sep 2025 02:59:34 +0000
Message-ID: <433252.rc2314808167@nixpkgs.nixlore.dev>
In-Reply-To: <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2314808167
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -13,6 +13,8 @@
>    libXext,
>    libXmu,
>    libXi,
> +  vtk,
> +  withVtk ? false,

what we might use in cadquery-ocp is 
```
opencascade-occt.override {inherit (python3Packages) vtk; withVtk = false;}
```
so we are not providing opencascade-occtWithVtk in all-packages.nix.
However, this make it hard to check wether withVtk option do work for opencascade-occt in this pull request.

Can we add 
```
passthru = {
    tests = {
       withVtk = opencascade-occt.override { withVtk = true;};
    };
};
```
So we can check the build in ofborg or nixpkgs-review pr 433252 -p opencascade-occt.tests.withVtk while not adding redundant opencascade-occtWithVtk in all-packages.nix
