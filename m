From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Tue, 02 Jun 2026 20:23:14 +0000
Message-ID: <519925.c4606707865@nixpkgs.nixlore.dev>
In-Reply-To: <519925@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925#issuecomment-4606707865
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, `torch` is now building with ROCm support. `torchcodec` is failing though:
```
-- Found pybind11: /nix/store/js9am9k26yhv887r63ka93d8xaxk0if3-python3.13-pybind11-3.0.4/include (found version "3.0.4")
Building PyTorch for GPU arch: gfx900;gfx906;gfx908;gfx90a;gfx942;gfx950;gfx1030;gfx1100;gfx1101;gfx1102;gfx1103;gfx1150;gfx1151;gfx1200;gfx1201
-- Found HIP: /nix/store/fd3ily0d51r4i1f1n2cdvx0vaamr3dql-rocm-merged (found suitable version "7.2.53211-9999", minimum required is "1.0")
HIP VERSION: 7.2.53211-9999
-- The HIP compiler identification is unknown
CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/CMakeDetermineHIPCompiler.cmake:197 (message):
  Failed to find ROCm root directory.
Call Stack (most recent call first):
  /nix/store/vscm049p4n9pky1h28h1cvlxys3sfmsj-python3.13-torch-2.12.0-dev/share/cmake/Caffe2/public/LoadHIP.cmake:104 (enable_language)
  /nix/store/vscm049p4n9pky1h28h1cvlxys3sfmsj-python3.13-torch-2.12.0-dev/share/cmake/Caffe2/Caffe2Config.cmake:74 (include)
  /nix/store/vscm049p4n9pky1h28h1cvlxys3sfmsj-python3.13-torch-2.12.0-dev/share/cmake/Torch/TorchConfig.cmake:62 (find_package)
  src/torchcodec/_core/CMakeLists.txt:8 (find_package)
```
