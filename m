From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Thu, 14 Aug 2025 05:23:15 +0000
Message-ID: <433252.rc2275467131@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2273341092@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2273341092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2275467131
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -13,8 +13,15 @@
> [...]
> +  vtk,
> +
> +  enableExceptions ? false,
> +  withVtk ? false,
>  }:
>  
> +let
> +  vtkWithoutOcct = vtk.override { withOcct = false; };

Sounds good, if a package e.g. freecad depends on both opencascade-occt and vtk, we can use opencascade-occt.vtk to reduce closure size.
