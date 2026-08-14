From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab: 4.5.8 -> 4.5.10
Date: Fri, 14 Aug 2026 16:12:34 +0000
Message-ID: <549820.rc3785424502@nixpkgs.nixlore.dev>
In-Reply-To: <549820.rc3778616033@nixpkgs.nixlore.dev>
References: <549820@nixpkgs.nixlore.dev> <549820.rc3778616033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549820#discussion_r3785424502
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
> @@ -74,12 +74,9 @@ buildPythonPackage (finalAttrs: {
> [...]
> -    "--set"
> -    "JUPYTERLAB_DIR"
> -    "$out/share/jupyter/lab"
> -  ];
> -
> +  preFixup = ''
> +    makeWrapperArgs+=(--set JUPYTERLAB_DIR "$out/share/jupyter/lab")
> +  '';

I removed the change for now. We can make it in a separate PR.
