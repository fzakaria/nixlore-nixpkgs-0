From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Thu, 14 Aug 2025 02:34:19 +0000
Message-ID: <433252.rc2275182600@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2273341092@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2273341092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2275182600
X-GitHub-Login: tnytown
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

How do you feel about adding `vtk` as a `passthru` for `opencascade-occt`? I think it might help us keep this synced. I don't like having a separately defined override ~~here~~ in `cadquery-ocp`.
