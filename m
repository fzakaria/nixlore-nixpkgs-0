From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlflow{,-server}: fix server startup and missing UI
Date: Fri, 22 May 2026 11:42:13 +0000
Message-ID: <519345.rc3288091988@nixpkgs.nixlore.dev>
In-Reply-To: <519345.patch.cb52e5fc59df@nixpkgs.nixlore.dev>
References: <519345@nixpkgs.nixlore.dev> <519345.patch.cb52e5fc59df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519345#discussion_r3288091988
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
> @@ -31,26 +28,32 @@
> [...]
> -    mv pyproject.release.toml pyproject.toml
> +  # Nix-wrapped python populates sys.path via NIX_PYTHONPATH/site hooks,
> +  # but PYTHONPATH stays unset in os.environ. mlflow spawns the server
> +  # in a subprocess with a curated env, so without this patch the child
> +  # interpreter cannot import uvicorn / mlflow itself.
> +  postInstall = ''
> +    patch -p1 -d "$out/lib/python"*/site-packages < ${./subprocess-pythonpath.patch}
>    '';

Have you tried to apply the patch in the `patchPhase` (i.e. using `patches = [ ]`). It should work I think.
