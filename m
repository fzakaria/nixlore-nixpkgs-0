From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sat, 04 Jul 2026 11:18:39 +0000
Message-ID: <498040.rc3523058941@nixpkgs.nixlore.dev>
In-Reply-To: <498040.rc3518738101@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev> <498040.rc3518738101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3523058941
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -378,6 +384,18 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
> [...]
> +    "flashinfer-cubin"
> +    "nvidia-cudnn-frontend"
> +
> +    # QuACK and Cutlass DSL seem to be added only for FA4
> +    # which in our case handles its own deps
> +    "nvidia-cutlass-dsl"
> +    "quack-kernels"
> +  ];

Alright, for pythonRemoveDependencies I'm now just using:
```
"tilelang"
"fastsafetensors"
```
and instead of dropping `tokenspeed-mla`, I've added it to `dependencies`. `tokenspeed-mla` also brings in `apache-tvm-ffi` as a dependency.

CUDA build is functional with this and the other changes I mentioned above :)
