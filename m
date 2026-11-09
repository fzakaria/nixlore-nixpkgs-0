From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-{bin,metal}: 0.32.0 -> 0.32.4
Date: Mon, 09 Nov 2026 23:26:55 +0000
Message-ID: <572522.rc4519212821@nixpkgs.nixlore.dev>
In-Reply-To: <572522.rc4238578341@nixpkgs.nixlore.dev>
References: <572522@nixpkgs.nixlore.dev> <572522.rc4238578341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572522#discussion_r4519212821
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
> @@ -83,6 +84,18 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  # Check that mlx and mlx-metal can be combined with python.withPackages.
> +  # In 0.32.0, both wheels shipped the same Python modules, but their generated
> +  # .pyc files embedded different store paths and collided when building the environment.
> +  passthru.tests.pythonEnv =
> +    let
> +      env = python.withPackages (_: [ finalAttrs.finalPackage ]);
> +    in
> +    runCommand "mlx-bin-python-env" { } ''

Dropping it and bumping the package to latest.
