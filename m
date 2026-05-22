From: "gquetel" <gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlflow{,-server}: fix server startup and missing UI
Date: Fri, 22 May 2026 13:45:31 +0000
Message-ID: <519345.rc3288816743@nixpkgs.nixlore.dev>
In-Reply-To: <519345.rc3288086798@nixpkgs.nixlore.dev>
References: <519345@nixpkgs.nixlore.dev> <519345.rc3288086798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519345#discussion_r3288816743
X-GitHub-Login: gquetel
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

Should be OK now.
