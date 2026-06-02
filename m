From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-memory-saver: init at 0.0.9.post1
Date: Tue, 02 Jun 2026 11:47:37 +0000
Message-ID: <527095.rc3340916341@nixpkgs.nixlore.dev>
In-Reply-To: <527095.patch.a8e8c1d3bd43@nixpkgs.nixlore.dev>
References: <527095@nixpkgs.nixlore.dev> <527095.patch.a8e8c1d3bd43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527095#discussion_r3340916341
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-memory-saver/default.nix b/pkgs/development/python-modules/torch-memory-saver/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    CUDA_HOME = symlinkJoin {
> +      name = "cudatoolkit-joined";
> +      paths = [
> +        cudaPackages.cuda_nvcc # crt/host_defines.h
> +        cudaPackages.cuda_cudart # cuda_runtime_api.h
> +      ];
> +    };
> +  };

Either this package works only with CUDA, and then add `broken = !cudaSupport;` in `meta`, or it can work without it too, and then, those env variables should be under `lib.optionalAttrs cudaSupport`.
