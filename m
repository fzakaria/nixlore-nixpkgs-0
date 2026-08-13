From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab: 4.5.8 -> 4.5.10
Date: Thu, 13 Aug 2026 19:50:09 +0000
Message-ID: <549820.rc3778616033@nixpkgs.nixlore.dev>
In-Reply-To: <549820.patch.9bdc1c94550f@nixpkgs.nixlore.dev>
References: <549820@nixpkgs.nixlore.dev> <549820.patch.9bdc1c94550f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549820#discussion_r3778616033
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

Does
```suggestion
  makeWrapperArgs = [
    "--set"
    "JUPYTERLAB_DIR"
    "${placeholder "out"}/share/jupyter/lab"
  ];
```
work?
I also think this change should be made in a separate commit that explains the rationale.
