From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.setupCudaHook: include nvcc in CUDAToolkit_ROOT
Date: Sun, 26 Jul 2026 09:18:09 +0000
Message-ID: <545542.rc3652170871@nixpkgs.nixlore.dev>
In-Reply-To: <545542.patch.7990e968cb8d@nixpkgs.nixlore.dev>
References: <545542@nixpkgs.nixlore.dev> <545542.patch.7990e968cb8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545542#discussion_r3652170871
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh b/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
> @@ -55,6 +55,11 @@ setupCUDAToolkit_ROOT() {
>      fi
>    done
>  
> +  local nvccExe
> +  if nvccExe="$(type -P nvcc)"; then
> +    addToSearchPathWithCustomDelimiter ";" CUDAToolkit_ROOT "${nvccExe%/bin/nvcc}"
> +  fi
> +

> (cuda_nvcc is in nativeBuildInputs so the for loop at the start of setupCUDAToolkit_ROOT() misses it bc it only collects host-side deps)

I'm leaning towards removing the offset guard instead, @ConnorBaker wdyt?
