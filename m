From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Fri, 15 Aug 2025 00:52:50 +0000
Message-ID: <433252.rc2278019676@nixpkgs.nixlore.dev>
In-Reply-To: <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2278019676
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -13,8 +13,13 @@
> [...]
> +  vtk,
> +  withVtk ? false,
>  }:
>  
> +let
> +  vtk' = vtk.override { withOcct = false; };
> +in
>  stdenv.mkDerivation rec {

We can solve the cyclic dep of occt <-> vtk in two way:
1. build occt by default without vtk, then vtk by default with occt, then occt with vtk
2. build vtk by default without occt, then occt by default with vtk, then vtk with occt

In fact we are seeking the first approach. IMO we dont need overriding vtk here hence avoiding rebuild of another vtk.
Also, we dont need the first commit that add an option withOcct to vtk.
