From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numba-cuda: init at 0.30.4
Date: Fri, 18 Sep 2026 18:36:59 +0000
Message-ID: <560567.rc4049622686@nixpkgs.nixlore.dev>
In-Reply-To: <560567.rc4048569218@nixpkgs.nixlore.dev>
References: <560567@nixpkgs.nixlore.dev> <560567.rc4048569218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560567#discussion_r4049622686
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba-cuda/default.nix b/pkgs/development/python-modules/numba-cuda/default.nix
> @@ -0,0 +1,214 @@
> [...]
> +
> +  libCudaPath =
> +    # `cuda_compat` provides `libcuda.so` on pre-Thor Jetsons
> +    if (cudaPackages.cuda_compat.meta.available or false) then
> +      cudaPackages.cuda_compat
> +    # Else: the host driver library
> +    else
> +      addDriverRunpath.driverLink;

No, the `/lib` suffix is added in the code.
