From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llrCUDA: init at 4.0.0
Date: Thu, 26 Mar 2026 22:47:05 +0000
Message-ID: <491184.rc2998076986@nixpkgs.nixlore.dev>
In-Reply-To: <491184.patch.888db0f1bcff@nixpkgs.nixlore.dev>
References: <491184@nixpkgs.nixlore.dev> <491184.patch.888db0f1bcff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491184#discussion_r2998076986
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llrCUDA/package.nix b/pkgs/by-name/ll/llrCUDA/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  buildInputs = [
> +    gmp
> +    cudaPackages.cuda_cudart
> +    cudaPackages.libcufft
> +    cudaPackages.cuda_cccl
> +  ];
> +
> +  NIX_LDFLAGS = "-L${gmp}/lib -L${cudaPackages.cuda_cudart}/lib";

```suggestion
  env = {
    NIX_LDFLAGS = lib.concatStringsSep " " [
      "-L${lib.getLib gmp}/lib"
      "-L${lib.getLib cudaPackages.cuda_cudart}/lib"
    ];
  };
```
