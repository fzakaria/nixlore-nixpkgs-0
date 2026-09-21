From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dask-glm: fixes
Date: Mon, 21 Sep 2026 20:22:51 +0000
Message-ID: <565343.rc4066093576@nixpkgs.nixlore.dev>
In-Reply-To: <565343.patch.0b326d2f44a7@nixpkgs.nixlore.dev>
References: <565343@nixpkgs.nixlore.dev> <565343.patch.0b326d2f44a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565343#discussion_r4066093576
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-glm/default.nix b/pkgs/development/python-modules/dask-glm/default.nix
> @@ -66,15 +83,100 @@ buildPythonPackage rec {
> [...]
> +    "dask_glm/tests/test_algos_families.py::test_methods[dask-95-6-70605-lbfgs]"
> +    "dask_glm/tests/test_algos_families.py::test_methods[numpy-100-2-20009-lbfgs]"
> +    "dask_glm/tests/test_algos_families.py::test_methods[numpy-250-12-90210-lbfgs]"
> +    "dask_glm/tests/test_algos_families.py::test_methods[numpy-95-6-70605-lbfgs]"
> +  ]
> +  ++ lib.optionals (!cudaSupport) [
> +    # cupy_backends.cuda.api.runtime.CUDARuntimeError: cudaErrorInsufficientDrive...
> +    "dask_glm/tests/test_algos_families.py::test_basic_reg_descent[cupy-reg0-0.01-Logistic-1-1000-proximal_grad-kwargs1]"

Don't bother with using `path::test_name[variant]`. Just skip `test_name`. It's not a big deal if we get false positives.
