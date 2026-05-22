From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlflow{,-server}: fix server startup and missing UI
Date: Fri, 22 May 2026 11:41:13 +0000
Message-ID: <519345.rc3288086798@nixpkgs.nixlore.dev>
In-Reply-To: <519345.patch.5fb68dfd6aef@nixpkgs.nixlore.dev>
References: <519345@nixpkgs.nixlore.dev> <519345.patch.5fb68dfd6aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519345#discussion_r3288086798
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow-tracing/default.nix b/pkgs/development/python-modules/mlflow-tracing/default.nix
> @@ -15,23 +13,23 @@
> [...]
> -
> -  build-system = [
> -    setuptools
> -  ];
> +  format = "wheel";
> +
> +  # mlflow fetches a PyPI wheel since the JS UI is absent from the GitHub source.
> +  # mlflow-tracing inherited mlflow's src, but the wheel layout is incompatible with

I'd just use `fetchFromGitHub` then, same for `mlflow-skinny`. We can still `inherit` the version.
