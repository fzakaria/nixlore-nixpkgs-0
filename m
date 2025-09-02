From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 02 Sep 2025 05:57:07 +0000
Message-ID: <433252.rc2314986443@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2314808167@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2314808167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2314986443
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

I am against the old form
```
let
    self = ...
in
```
compared to using finalAttrs.

>  passthru is restricted to the one version behind that attribute.

Using opencascade-occt directly as an input argument may not be ideal, but it’s sufficient for testing the withVtk build.
Since the change is small compared to the overall file indentation, it will be easy to switch to finalAttrs in a future upgrade.
