From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Fri, 15 Aug 2025 01:45:28 +0000
Message-ID: <433252.rc2278062555@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2278019676@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2278019676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2278062555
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

it's common practice we use a-without-b -> b -> a to resolve cyclic dependecy. It's fine we have a-without-b in closure a.
