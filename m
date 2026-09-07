From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numba-cuda: init at 0.30.4
Date: Mon, 07 Sep 2026 19:08:49 +0000
Message-ID: <560567.rc3952134880@nixpkgs.nixlore.dev>
In-Reply-To: <560567.patch.6fe9a6eefb4e@nixpkgs.nixlore.dev>
References: <560567@nixpkgs.nixlore.dev> <560567.patch.6fe9a6eefb4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560567#discussion_r3952134880
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba-cuda/default.nix b/pkgs/development/python-modules/numba-cuda/default.nix
> @@ -0,0 +1,226 @@
> [...]
> +        ];
> +      };
> +      includes = symlinkJoin {
> +        name = "numba-cuda-includes";
> +        paths = with cudaPackages; [
> +          (lib.getInclude cuda_cudart)
> +          # `cuda/atomic` & al., needed to compile the NRT headers with NVRTC
> +          (lib.getInclude cuda_cccl)

```suggestion
          (lib.getInclude cccl)
```
nit: cuda_cccl warns -> cccl
