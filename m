From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensordict: 0.9.1 -> 0.10.0
Date: Wed, 17 Sep 2025 21:59:10 +0000
Message-ID: <441191.rc2356877446@nixpkgs.nixlore.dev>
In-Reply-To: <441191.patch.77ad00c90db9@nixpkgs.nixlore.dev>
References: <441191@nixpkgs.nixlore.dev> <441191.patch.77ad00c90db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441191#discussion_r2356877446
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
> @@ -29,16 +29,21 @@
> [...]
>      repo = "tensordict";
>      tag = "v${version}";
> -    hash = "sha256-OdS9dw/BtSLZuY857O2njlFOMQj5IJ6v9c2aRP+H1Hc=";
> +    hash = "sha256-yxyA9BfN2hp1C3s+g2zBM2gVtckH3LV7luWw8DshFUs=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \

Ref:
> This was solved by having
two packages; the "nice" pybind11 package that stores the includes and CMake
files inside the package, that you get access to via functions in the package,
and a `pybind11-global` package that can be included via `pybind11[global]` if
you want the more invasive but discoverable file locations.

Yes, so this appears to be the right fix for us.
