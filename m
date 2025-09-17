From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensordict: 0.9.1 -> 0.10.0
Date: Wed, 17 Sep 2025 22:03:39 +0000
Message-ID: <441191.rc2356884803@nixpkgs.nixlore.dev>
In-Reply-To: <441191.patch.dfbce9a4d45d@nixpkgs.nixlore.dev>
References: <441191@nixpkgs.nixlore.dev> <441191.patch.dfbce9a4d45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441191#discussion_r2356884803
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -64,33 +73,46 @@
> [...]
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "pybind11[global]" "pybind11"
> +  '';
> +
>    build-system = [

Also `torch` and `numpy`? Not sure if they are actually relevant.
