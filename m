From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.napari-npe2: fix build
Date: Fri, 05 Sep 2025 11:22:13 +0000
Message-ID: <440266.rc2324821895@nixpkgs.nixlore.dev>
In-Reply-To: <440266.patch.2fdf333799ca@nixpkgs.nixlore.dev>
References: <440266@nixpkgs.nixlore.dev> <440266.patch.2fdf333799ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440266#discussion_r2324821895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari-npe2/default.nix b/pkgs/development/python-modules/napari-npe2/default.nix
> @@ -37,15 +37,17 @@ buildPythonPackage rec {
> [...]
> -    pytomlpp
> -    pyyaml
> +    tomli-w
>      rich
>      typer
> -    tomli-w
> +  ]
> +  ++ lib.optionals (pythonOlder "3.11") [

I don't think we support such old versions, right?
