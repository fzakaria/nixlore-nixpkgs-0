From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Tue, 30 Dec 2025 16:20:22 +0000
Message-ID: <469378.rc2653340680@nixpkgs.nixlore.dev>
In-Reply-To: <469378.rc2618448869@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev> <469378.rc2618448869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#discussion_r2653340680
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -307,6 +309,16 @@ buildPythonPackage.override { inherit stdenv; } rec {
>      ./fix-cmake-cuda-toolkit.patch
>      ./nvtx3-hpp-path-fix.patch
>    ]
> +  ++ lib.optionals (rocmSupport && (lib.versionAtLeast rocmPackages.clr.version "7.0")) [

I tried and I'm running into the same segmentation fault. Please understand that I'm new to this so it may be my fault. In my tests the problem occurs with aotriton0.10, but not with aotriton0.11.

Here's my flake.nix:
```
{
  description = "NixOs development flake for Python ML with ROCm support";

  inputs = {
    nixpkgs.url = "github:lunnova/nixpkgs/lunnova/rocm-7-inplace";
  };

  outputs = { self, nixpkgs }: let 

  in {
    devShells = {
      x86_64-linux = let
        pkgs = import nixpkgs {
          system = "x86_64-linux";
          config = {
            allowUnfree = true; # Required for ROCm
            rocmSupport = true; # Enable ROCm support
          };
        };
      in {
        default = let
          python_rocm2 = (pkgs.python313.withPackages (ps: with pkgs.python313Packages; [
            diffusers torch peft diffusers huggingface-hub transformers protobuf sentencepiece accelerate gguf torchvision torchaudio timm torchsde numpy einops tokenizers safetensors aiohttp yarl pyyaml scipy tqdm psutil kornia  soundfile av
          ]));
        in pkgs.mkShell {
          name = "ml-python-dev-shell";
          packages = with pkgs; [
            python_rocm2
            bashInteractive
            llama-cpp
            rocmPackages.rocminfo
            rocmPackages.rocm-smi
          ];
          shellHook = ''
            export PS1="\[\033[01;32m\][ml-python-default: \W]\$ \[\033[00m\]"
          ''  ;
        };
      };
    };
  };
}

```
flake.lock:
```
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1766787736,
        "narHash": "sha256-ALDg8Q8GFyhTksBL9y/ADThheKOe9He5yxu5udYKHCY=",
        "owner": "lunnova",
        "repo": "nixpkgs",
        "rev": "0592b0013528885b1a5faa333b67bfbd69188f2e",
        "type": "github"
      },
      "original": {
        "owner": "lunnova",
        "ref": "lunnova/rocm-7-inplace",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
gemma.py:
```
from transformers import pipeline
import torch

pipe = pipeline("text-generation", model="google/gemma-3-1b-it", device="cuda", torch_dtype=torch.bfloat16)

messages = [
    [
        {
            "role": "system",
            "content": [{"type": "text", "text": "You are a helpful assistant."},]
        },
        {
            "role": "user",
            "content": [{"type": "text", "text": "Write a poem on Hugging Face, the company"},]
        },
    ],
]

output = pipe(messages, max_new_tokens=50)
print(output)
```
python gemma.py is crashing:
```
[ml-python-default: rocm702]$ python ./gemma.py 
`torch_dtype` is deprecated! Use `dtype` instead!
model.safetensors: 100%|██████████████████| 2.00G/2.00G [02:35<00:00, 12.9MB/s]
generation_config.json: 100%|█████████████████| 215/215 [00:00<00:00, 1.05MB/s]
Device set to use cuda
Segmentation fault         (core dumped) python ./gemma.py
```
Journalctl output is here:
https://gist.github.com/joostn/e0a932af9e6222b9ffd12e9d2f30cff4

Device is AMD Radeon RX 7900 XTX, gfx1100

This is the same error I got previously.

I also tried with (suggested by Gemini):
export HSE_GFX_ARCH_OVERRIDE=11.0.0
export ROCM_TARGET_LST=gfx1100
export TRITON_ALWAYS_COMPILE=1
but that didn't help.

I can get it working by adding this overlay in flake.nix:
```
            (final: prev: {
              rocmPackages = prev.rocmPackages.overrideScope (rcFinal: rcPrev: {
                aotriton = rcPrev.aotriton.overrideAttrs (finalAttrs: oldAttrs: {
                  version = "0.11b";
                  src = prev.fetchFromGitHub {
                    owner = "ROCm";
                    repo = "aotriton";
                    tag = finalAttrs.version;
                    hash = "sha256-QXkNB3vNmPg4/m23OMuBBX4cjZQ3zQPotaeimFMbclc=";
                    leaveDotGit = true;
                    # fetch all submodules except unused triton submodule that is ~500MB
                    postFetch = ''
                      cd $out
                      git reset --hard HEAD
                      for submodule in $(git config --file .gitmodules --get-regexp path | awk '{print $2}' | grep '^third_party/' | grep -v '^third_party/triton$'); do
                        git submodule update --init --recursive "$submodule"
                      done
                      find "$out" -name .git -print0 | xargs -0 rm -rf
                    '';

                  };

                  env = oldAttrs.env // {
                    AOTRITON_CI_SUPPLIED_SHA1 = "0000000000000000000000000000000000000000";
                  };

                  cmakeFlags = with prev; [
                    "-DAOTRITON_NO_PYTHON=ON" 
                    "-DAOTRITON_USE_TORCH=OFF"
                    # Use preinstalled triton from our python's site-packages
                    (lib.cmakeBool "AOTRITON_INHERIT_SYSTEM_SITE_TRITON" true)
                    # FP32 kernels are optional, turn them off to speed up builds and save space
                    # Perf sensitive code should be using BF16 or F16
                    (lib.cmakeBool "AOTRITON_ENABLE_FP32_INPUTS" false)
                    # Avoid kernels being skipped if build host is overloaded
                    (lib.cmakeFeature "AOTRITON_GPU_BUILD_TIMEOUT" "0")
                    # Manually define CMAKE_INSTALL_<DIR>
                    # See: https://github.com/NixOS/nixpkgs/pull/197838
                    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
                    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
                    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
                    # Note: build will warn "AMDGPU_TARGETS was not set, and system GPU detection was unsuccsesful."
                    # but this can safely be ignored, aotriton uses a different approach to pass targets
                    (lib.cmakeFeature "AOTRITON_TARGET_ARCH" "gfx1100")
                  ];
                  patches = [];
                });
              });
            })
          ];
```
I've also tried explicitly adding an overlay for 0.10 with hardcoded AOTRITON_TARGET_ARCH:
```
            (final: prev: {
              rocmPackages = prev.rocmPackages.overrideScope (rcFinal: rcPrev: {
                aotriton = rcPrev.aotriton.overrideAttrs (finalAttrs: oldAttrs: {
                  env = oldAttrs.env // {
                    AOTRITON_CI_SUPPLIED_SHA1 = "0000000000000000000000000000000000000000";
                  };

                  cmakeFlags = with prev; [
                    "-DAOTRITON_NO_PYTHON=ON" 
                    "-DAOTRITON_USE_TORCH=OFF"
                    # Use preinstalled triton from our python's site-packages
                    (lib.cmakeBool "AOTRITON_INHERIT_SYSTEM_SITE_TRITON" true)
                    # FP32 kernels are optional, turn them off to speed up builds and save space
                    # Perf sensitive code should be using BF16 or F16
                    (lib.cmakeBool "AOTRITON_ENABLE_FP32_INPUTS" false)
                    # Avoid kernels being skipped if build host is overloaded
                    (lib.cmakeFeature "AOTRITON_GPU_BUILD_TIMEOUT" "0")
                    # Manually define CMAKE_INSTALL_<DIR>
                    # See: https://github.com/NixOS/nixpkgs/pull/197838
                    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
                    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
                    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
                    # Note: build will warn "AMDGPU_TARGETS was not set, and system GPU detection was unsuccsesful."
                    # but this can safely be ignored, aotriton uses a different approach to pass targets
                    (lib.cmakeFeature "AOTRITON_TARGET_ARCH" "gfx1100")
                  ];
                });
              });
            })
          ];
```
but this again results in segmentation faults. So 0.11 works but 0.10 does not.

I have a solution so it's not a big deal. But perhaps this is helpful.

I've also tested llama.cpp and it works fine.
