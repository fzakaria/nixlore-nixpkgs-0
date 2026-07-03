From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Fri, 03 Jul 2026 09:01:13 +0000
Message-ID: <498040.rc3518738101@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3518738101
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

CUDA builds additionally require the following:

```suggestion
  "apache-tvm-ffi"
  "tilelang"
  "fastsafetensors"
  "tokenspeed-mla"
  ];
```

Might make sense to add these properly, especially fastsafetensors sounds like something that is desirable. I just focused on getting the package building (which it does with this change).

EDIT: At least `apache-tvm-ffi` is required at runtime, so it can't just be dropped here. Will test some more and report back.
