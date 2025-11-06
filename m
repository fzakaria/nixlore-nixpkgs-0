From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuda_compat: failed to build after nixpkgs update
Date: Thu, 06 Nov 2025 21:58:52 +0000
Message-ID: <458799.c3499545170@nixpkgs.nixlore.dev>
In-Reply-To: <458799@nixpkgs.nixlore.dev>
References: <458799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458799#issuecomment-3499545170
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
nix-repl> :p nixosConfigurations.Nix.pkgs.cudaPackages.cuda_compat.meta.platforms
[ "aarch64-linux" ]

nix-repl> :p nixosConfigurations.Nix.pkgs.cudaPackages.cuda_cudart.meta.platforms 
[
  "aarch64-linux"
  "x86_64-linux"
]

nix-repl> :p nixosConfigurations.Nix.pkgs.cudaPackages.cuda_cccl.meta.platforms   
[
  "aarch64-linux"
  "x86_64-linux"
]

nix-repl> :p nixosConfigurations.Nix.pkgs.cudaPackages.cuda_cudart.propagatedBuildInputs 
[
  «derivation /nix/store/vrfdm7mm4zpqcf9h2gy160zsqvcz1113-cuda12.8-cuda_cccl-12.8.90.drv»
  «derivation /nix/store/r7sgq2qvkhc89dfhnf6ak5kp2cbirzkm-cuda12.8-cuda_compat-12.8.39468522.drv»
]

```
`pkgs/development/cuda-modules/packages/cuda_cudart.nix`

```nix
  propagatedBuildInputs =
    # TODO(@SomeoneSerge): Consider propagating `crt/host_config.h`, but only
    # once we managed to split out `cuda_nvcc`'s headers into a separate output
    #
    # TODO(@connorbaker): Check that the dependency offset for this is correct.
    #
    # [ (lib.getInclude cuda_nvcc) ]

    # TODO(@connorbaker): From CUDA 13.0, crt/host_config.h is in cuda_crt
    lib.optionals (cudaAtLeast "13.0") [ (lib.getOutput "include" cuda_crt) ]
    # Add the dependency on CCCL's include directory.
    # - nv/target
    # TODO(@connorbaker): Check that the dependency offset for this is correct.
    ++ [ (lib.getOutput "include" cuda_cccl) ]
    # NOTE: cuda_compat may be null or unavailable
    ++ lib.optionals (cuda_compat.meta.available or false) [ cuda_compat ];

```

So, cuda_compat should be available only when aarch64 hostBuildSystem right?
