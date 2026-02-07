From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cuda-bindings: init at 12.8.0
Date: Sat, 07 Feb 2026 12:12:28 +0000
Message-ID: <482638.rc2777474471@nixpkgs.nixlore.dev>
In-Reply-To: <482638.rc2723165047@nixpkgs.nixlore.dev>
References: <482638@nixpkgs.nixlore.dev> <482638.rc2723165047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482638#discussion_r2777474471
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +        (lib.getInclude cuda_nvrtc) # nvrtc.h
> +        (lib.getInclude cuda_profiler_api) # cudaProfiler.h, cuda_profiler_api.h
> +      ];
> +    };
> +  };
> +
> +  buildInputs = [
> +    cudaPackages.cuda_nvcc # crt/host_defines.h

Note also that, in general, `CUDA_HOME` is an anti-pattern we're trying to get rid of
