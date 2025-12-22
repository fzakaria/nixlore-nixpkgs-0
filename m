From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.polars: 1.31.0 -> 1.36.1
Date: Mon, 22 Dec 2025 03:42:47 +0000
Message-ID: <472819.rc2638542978@nixpkgs.nixlore.dev>
In-Reply-To: <472819.rc2638162221@nixpkgs.nixlore.dev>
References: <472819@nixpkgs.nixlore.dev> <472819.rc2638162221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472819#discussion_r2638542978
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -50,34 +50,27 @@ in
> [...]
>    requiredSystemFeatures = [ "big-parallel" ];
> 
> -  build-system = [ rustPlatform.maturinBuildHook ];
> +  build-system = [
> +    rustPlatform.maturinBuildHook
> +    python.pkgs.build
> +    python.pkgs.setuptools
> +  ];

`build` needs to be explicitly included to be able to run `pyproject-build`, and using `python3Packages` errored with `do not use python3Packages when building Python packages, specify each used package as a separate argument`.

So I did `build-system = [ setuptools build ];` (added those to the toplevel args), and moved `maturinBuildHook` to `nativeBuildInputs`.
