From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numba-cuda: init at 0.30.4
Date: Fri, 18 Sep 2026 16:30:18 +0000
Message-ID: <560567.rc4048629489@nixpkgs.nixlore.dev>
In-Reply-To: <560567.patch.6fe9a6eefb4e@nixpkgs.nixlore.dev>
References: <560567@nixpkgs.nixlore.dev> <560567.patch.6fe9a6eefb4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560567#discussion_r4048629489
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba-cuda/default.nix b/pkgs/development/python-modules/numba-cuda/default.nix
> @@ -0,0 +1,214 @@
> [...]
> +          (lib.getOutput "static" cuda_cudart)
> +          (lib.getLib cuda_nvrtc)
> +          (lib.getLib libnvjitlink)
> +          (lib.getInclude cuda_cudart)
> +          # `cuda/atomic` & al., to compile the NRT headers with NVRTC
> +          (lib.getInclude cccl)
> +        ];
> +      };

How much effort do you think it would be to patch it so it doesn't need everything in a single directory?
