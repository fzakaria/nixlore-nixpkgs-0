From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.scanpy: init at 1.11.4
Date: Fri, 15 Aug 2025 17:12:06 +0000
Message-ID: <433795.rc2279521736@nixpkgs.nixlore.dev>
In-Reply-To: <433795.rc2278211675@nixpkgs.nixlore.dev>
References: <433795@nixpkgs.nixlore.dev> <433795.rc2278211675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433795#discussion_r2279521736
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
> @@ -72,51 +72,31 @@ buildPythonPackage rec {
> [...]
> -    "src/anndata/experimental/multi_files/_anncollection.py"
> -    "src/anndata/utils.py"
> -  ];
> +  preCheck = ''
> +    export NUMBA_CACHE_DIR=$(mktemp -d);
> +  '';
> +
> +  doCheck = false;

got it, thanks for adding the clarifying comment
