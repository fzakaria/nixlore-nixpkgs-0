From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 02 Sep 2025 06:39:57 +0000
Message-ID: <433252.rc2315068139@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2315019885@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2315019885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2315068139
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -33,8 +34,15 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # patch does not apply against 7.9+, it was submitted upstream for future
> +    # inclusion: https://github.com/Open-Cascade-SAS/OCCT/pull/683
> +    ./vtk-draw-conditional-glx.patch
>    ];
>  
> +  # This value is overridable with `overrideAttrs` in `passthru`.
> +  env.WITH_VTK = withVtk;

I am not sure whether the legacy opencascade-occt builds with vtk.
However opencascade-occt_7_6.tests.withVtk = opencascade-occt.tests.withVtk if we use opencascade-occt as input argument, Which may not be ideal.

The purpose of using passthru.tests is to integrate with ofborg's tests check when upgrading opencascade-occt, The official Nix Hydra does not build attributes under passthru.tests. In that case, it's acceptable to simply use opencascade-occt as an input argument.

> BTW are you going to pick up maintainership of opencascade-occt ?

I am a downstream consumer of opencascade-occt, and i will make propose change to occt when needed. However, maintaining VTK and other related packages has been a burden for me.
