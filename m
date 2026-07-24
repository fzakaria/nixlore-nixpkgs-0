From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openimagedenoise
Date: Fri, 24 Jul 2026 23:49:50 +0000
Message-ID: <545409.c5075643611@nixpkgs.nixlore.dev>
In-Reply-To: <545409@nixpkgs.nixlore.dev>
References: <545409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545409#issuecomment-5075643611
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this (known-good 61b7c44c4073 → known-bad e2587caef70c, starting from my system's current nixpkgs since I know that built successfully) with a bit of help from Claude, and we found that the problem was introduced to the nixos-unstable branch in 307e8e4aa087 (#541843). The specific issue is  the cmake 4.1.2 → 4.3.4 bump (#529977): building `openimagedenoise` at the known-bad revision with only cmake overridden back to 4.1.2 succeeds.

This is a manifestation of the same underlying issue as #544701. `openimagedenoise` hits it (while most CUDA packages don't) because its CUDA device is an `ExternalProject` superbuild whose inner project is `LANGUAGES CXX` and calls `find_package(CUDAToolkit 12.8 REQUIRED)` before `enable_language(CUDA)`, so there's no `CMAKE_CUDA_COMPILER` for `FindCUDAToolkit` to fall back on.

It's not something I'd submit as a PR, but I do have a local work-around configured as an overlay on my system:

```nix
        (final: prev: {
          openimagedenoise = prev.openimagedenoise.overrideAttrs (old: {
            buildInputs = (old.buildInputs or []) ++ [final.cudaPackages.cuda_nvcc];
          });
        })
```
