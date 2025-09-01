From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Mon, 01 Sep 2025 22:06:54 +0000
Message-ID: <433252.rc2314606520@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2314599498@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2314599498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2314606520
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -33,7 +35,8 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/Open-Cascade-SAS/OCCT/commit/7236e83dcc1e7284e66dc61e612154617ef715d6.diff";
>        hash = "sha256-NoC2mE3DG78Y0c9UWonx1vmXoU4g5XxFUT3eVXqLU60=";
>      })
> -  ];
> +  ]
> +  ++ lib.optional (withVtk && lib.versionOlder version "7.9.0") ./vtk-draw-conditional-glx.patch;

I can do whatever people are comfortable with, but IMO this patch is pretty maintainable and VTK is the only blocker to getting `build123d` working on Darwin in #433247. Alternatively if we don't want to carry the patch I can go back to disabling `Draw` on Darwin as OCP does.
