From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuvs: init at 26.08.01
Date: Sun, 25 Oct 2026 16:52:55 +0000
Message-ID: <578873.rc4371591534@nixpkgs.nixlore.dev>
In-Reply-To: <578873.patch.78884c6d37a3@nixpkgs.nixlore.dev>
References: <578873@nixpkgs.nixlore.dev> <578873.patch.78884c6d37a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578873#discussion_r4371591534
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuvs/package.nix b/pkgs/development/cuda-modules/packages/cuvs/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  doCheck = false; # needs gpu
> +
> +  nativeCheckInputs = [ ctestCheckHook ];
> +  checkInputs = [ cuda_profiler_api ];
> +  disabledTests = [
> +    "cuvs_c_verify_install_headers" # makes nix-incompatible assumptions about the environment
> +    # needs codebooks downloaded at configure time
> +    "NEIGHBORS_ANN_VAMANA_TEST"

```suggestion
    # makes nix-incompatible assumptions about the environment
    "cuvs_c_verify_install_headers"

    # needs codebooks downloaded at configure time
    "NEIGHBORS_ANN_VAMANA_TEST"
```
