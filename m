From: "marnunez" <marnunez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama-cuda fails to build with CMake 4.3 due to split CUDAToolkit_ROOT
Date: Mon, 27 Jul 2026 16:54:21 +0000
Message-ID: <546362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546362
X-GitHub-Login: marnunez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`ollama-cuda` fails to build after updating nixpkgs from `241313f4e8e508cb9b13278c2b0fa25b9ca27163` to `624af665418d3c65d544145b4d34ad696439570e`.

The CUDA child build receives Nixpkgs' semicolon-separated `CUDAToolkit_ROOT` and CMake 4.3.4 treats the complete list as one toolkit directory, so it cannot locate `nvcc`:

```text
-- Could not find `nvcc` executable in path specified by environment variable CUDAToolkit_ROOT=/nix/store/...-libcublas-...-dev;/nix/store/...-cuda_cudart-...;/nix/store/...-libcublas-...-include;/nix/store/...-cuda_cccl-...;/nix/store/...-libcublas-...-lib
CMake Error at .../ggml/src/ggml-cuda/CMakeLists.txt:268 (message):
  CUDA Toolkit not found
```

This is a regression from the earlier revision, where `ollama-cuda` 0.32.1 built successfully with CMake 4.1.2. The updated revision builds Ollama 0.32.3 with CMake 4.3.4.

## Steps to reproduce

Build `ollama-cuda` from nixpkgs revision `624af665418d3c65d544145b4d34ad696439570e`, optionally restricting the architecture to make the test smaller:

```nix
(pkgs.ollama-cuda.override {
  cudaArches = [ "89" ];
})
```

## Analysis

The CUDA setup hook constructs `CUDAToolkit_ROOT` from split CUDA outputs. The Ollama derivation also creates a conventional merged toolkit named `cudaToolkit`, containing `nvcc`, `cuda_cudart`, `libcublas`, and `cccl`, but only derives `CUDA_PATH` from it.

With CMake 4.1.2, `FindCUDAToolkit` found `nvcc` on `PATH` and the build succeeded despite the split root. CMake 4.3.4 now rejects the explicitly defined root before reaching that fallback.

Pointing `CUDAToolkit_ROOT` at one valid merged toolkit fixes the build. I verified this using a local override:

```nix
((pkgs.ollama-cuda.override {
  cudaArches = [ "89" ];
}).overrideAttrs (oldAttrs: {
  preBuild = ''
    export CUDAToolkit_ROOT="${pkgs.cudaPackages.cudatoolkit}"
  '' + oldAttrs.preBuild;
}))
```

The fixed build reports:

```text
-- Found CUDAToolkit: /nix/store/...-cuda_nvcc-12.9.86/include (found version "12.9.86")
-- CUDA Toolkit found
Successfully managed to find version 0.32.3 ...
```

A narrower fix in `pkgs/by-name/ol/ollama/package.nix` should be able to use the derivation's existing `cudaToolkit` binding for CUDA builds rather than the full public `cudaPackages.cudatoolkit` used by the external override, for example by exporting `CUDAToolkit_ROOT="${cudaToolkit}"` in `preBuild` when `enableCuda` is true.

## Metadata

```text
 - system: "x86_64-linux"
 - host os: Linux 7.1.3, NixOS 26.11
 - sandbox: yes
 - Nix: 2.34.8
 - failing nixpkgs: 624af665418d3c65d544145b4d34ad696439570e
 - working nixpkgs: 241313f4e8e508cb9b13278c2b0fa25b9ca27163
 - CUDA: 12.9
 - GPU architecture used for reproduction: sm_89
```

Maintainer: @prusnak

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546362
