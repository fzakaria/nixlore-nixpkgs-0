From: "gquetel" <gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlflow{,-server}: fix server startup and missing UI
Date: Fri, 22 May 2026 13:00:37 +0000
Message-ID: <519345.rc3288517300@nixpkgs.nixlore.dev>
In-Reply-To: <519345.rc3288091988@nixpkgs.nixlore.dev>
References: <519345@nixpkgs.nixlore.dev> <519345.rc3288091988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519345#discussion_r3288517300
X-GitHub-Login: gquetel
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

From what i understand,  `wheelUnpackPhase` only copy the wheel so that `pipInstallHook` can then run (https://nixos.org/manual/nixpkgs/stable/#setup-hooks). Because the wheel is not extracted, there isn’t really anything to run patch to ? I am unsure that adding hooks before and after the `patchPhase` to extract and then recreate the wheel would be a better solution ?
