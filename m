From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cudnn-frontend: build fails
Date: Wed, 22 Jul 2026 21:59:36 +0000
Message-ID: <544701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544701
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/cuda-maintainers 

cudnn-frontend fails to build.

```console
nix build -f . --argstr system x86_64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }' cudaPackages.cudnn-frontend
```

Example failure:

```console
CMake Error at /nix/store/gnbmylid6d1sca3laipjladhv2b73h83-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:911 (message):
  Could not find `nvcc` executable in path specified by variable
  CUDAToolkit_ROOT=/nix/store/npvh5jddvqbsp5w9qcbiy8xjxh0cx33j-cuda12.9-cuda_cudart-12.9.79/nix/store/wns47rjpx62iihn66xgzzf3lnhdc5jni-cuda12.9-cuda_nvrtc-12.9.86-include/nix/store/s66b8d62glpr5f49vvm55nknf44xxc0k-cuda12.9-cuda_cccl-12.9.27/nix/store/s4pgr414srg5311qml2xbxddm8jip5m6-cuda12.9-cudnn-9.22.0.52-lib/nix/store/zqafl8vqiz6i3i9ksq869rgbd70pzccc-cuda12.9-cudnn-9.22.0.52-dev/nix/store/rsi46i0wh9pzx69bx6rcjmnbm3c898hl-cuda12.9-cuda_nvrtc-12.9.86-lib/nix/store/sjpijmkqp3rdxx1d3sfb2p68fk8l2w5s-cuda12.9-cudnn-9.22.0.52-include/nix/store/ilqss04fab3wg5xd8gl2m599kzw6vsqx-cuda12.9-cuda_nvrtc-12.9.86-dev/nix/store/b6hqxaz5vcf4m25hgj42qfhvw714s4mp-cuda12.9-libcublas-12.9.1.4-lib/nix/store/9x15xc2dv3lil6sg5zcz8ij8mw4giyjs-cuda12.9-libcublas-12.9.1.4-include/nix/store/vqx40rrk4qj35b6gnxrd19agmn0h6zqb-cuda12.9-libcublas-12.9.1.4-dev
Call Stack (most recent call first):
  /nix/store/gnbmylid6d1sca3laipjladhv2b73h83-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:941 (_CUDAToolkit_find_failure_message)
  CMakeLists.txt:39 (find_package)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544701
