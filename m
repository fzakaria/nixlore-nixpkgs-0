From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab: 4.5.8 -> 4.5.10
Date: Fri, 14 Aug 2026 16:31:06 +0000
Message-ID: <549820.rc3785537993@nixpkgs.nixlore.dev>
In-Reply-To: <549820.rc3778616033@nixpkgs.nixlore.dev>
References: <549820@nixpkgs.nixlore.dev> <549820.rc3778616033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549820#discussion_r3785537993
X-GitHub-Login: haansn08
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

I can confirm that your suggested change also works. However the version with the change removed (which was merged into master now) results in a broken package:
```
JupyterLab Error
JupyterLab application assets not found in "/home/dev/nixpkgs/$out/share/jupyter/lab"
Please run `jlpm run build:core` then `jupyter lab build`
or use a different app directory
```
