From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] cudaPackages: remove 11.0-11.7
Date: Mon, 04 Aug 2025 00:47:10 +0000
Message-ID: <430797.patch.584554351e3c@nixpkgs.nixlore.dev>
In-Reply-To: <430797@nixpkgs.nixlore.dev>
References: <430797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430797/commits/584554351e3cc3f4a70f057f6ab5724b80af9cc4
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/_cuda/db/bootstrap/nvcc.nix  |  105 --
 .../cuda-modules/_cuda/fixups/cudnn.nix       |   21 +-
 .../cuda-modules/_cuda/fixups/libcufile.nix   |    6 -
 .../_cuda/fixups/libcusparse_lt.nix           |   24 +-
 .../cuda-modules/_cuda/fixups/libcutensor.nix |   24 +-
 .../_cuda/fixups/nsight_compute.nix           |   20 +-
 .../_cuda/fixups/nsight_systems.nix           |   43 +-
 .../cuda-modules/_cuda/fixups/tensorrt.nix    |    1 -
 .../cuda-library-samples/generic.nix          |    5 -
 .../cuda-modules/cuda-samples/extension.nix   |   11 -
 .../cuda-modules/cuda-samples/generic.nix     |    9 -
 .../cuda-modules/cuda/extension.nix           |    4 -
 .../cuda/manifests/feature_11.4.4.json        | 1212 ----------------
 .../cuda/manifests/feature_11.5.2.json        | 1224 ----------------
 .../cuda/manifests/feature_11.6.2.json        | 1224 ----------------
 .../cuda/manifests/feature_11.7.1.json        | 1244 -----------------
 .../cuda/manifests/redistrib_11.4.4.json      |  862 ------------
 .../cuda/manifests/redistrib_11.5.2.json      |  873 ------------
 .../cuda/manifests/redistrib_11.6.2.json      |  873 ------------
 .../cuda/manifests/redistrib_11.7.1.json      |  885 ------------
 .../cuda-modules/cudatoolkit/default.nix      |   45 +-
 .../cudatoolkit/redist-wrapper.nix            |   36 +-
 .../cuda-modules/cudatoolkit/releases.nix     |   48 -
 .../cuda-modules/cudnn/releases.nix           |   63 -
 .../generic/manifests/feature/manifest.nix    |    2 +-
 .../generic/manifests/redistrib/manifest.nix  |    2 +-
 .../autoAddCudaCompatRunpath/package.nix      |    2 +-
 .../cuda-modules/packages/nccl-tests.nix      |   13 +-
 .../cuda-modules/packages/nccl.nix            |   34 +-
 .../cuda-modules/packages/saxpy/package.nix   |   26 +-
 .../cuda-modules/tensorrt/releases.nix        |   42 -
 pkgs/test/cuda/default.nix                    |    8 -
 pkgs/top-level/all-packages.nix               |    8 -
 33 files changed, 92 insertions(+), 8907 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json

[nixlore: this patch is 314695 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/nvcc.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/nvcc.nix
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cudnn.nix b/pkgs/development/cuda-modules/_cuda/fixups/cudnn.nix
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/libcufile.nix b/pkgs/development/cuda-modules/_cuda/fixups/libcufile.nix
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/libcusparse_lt.nix b/pkgs/development/cuda-modules/_cuda/fixups/libcusparse_lt.nix
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/libcutensor.nix b/pkgs/development/cuda-modules/_cuda/fixups/libcutensor.nix
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix b/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix b/pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix b/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix
diff --git a/pkgs/development/cuda-modules/cuda-library-samples/generic.nix b/pkgs/development/cuda-modules/cuda-library-samples/generic.nix
diff --git a/pkgs/development/cuda-modules/cuda-samples/extension.nix b/pkgs/development/cuda-modules/cuda-samples/extension.nix
diff --git a/pkgs/development/cuda-modules/cuda-samples/generic.nix b/pkgs/development/cuda-modules/cuda-samples/generic.nix
diff --git a/pkgs/development/cuda-modules/cuda/extension.nix b/pkgs/development/cuda-modules/cuda/extension.nix
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.4.4.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.5.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.6.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_11.7.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.4.4.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.5.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.6.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_11.7.1.json
diff --git a/pkgs/development/cuda-modules/cudatoolkit/default.nix b/pkgs/development/cuda-modules/cudatoolkit/default.nix
diff --git a/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix b/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix
diff --git a/pkgs/development/cuda-modules/cudatoolkit/releases.nix b/pkgs/development/cuda-modules/cudatoolkit/releases.nix
diff --git a/pkgs/development/cuda-modules/cudnn/releases.nix b/pkgs/development/cuda-modules/cudnn/releases.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
diff --git a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
diff --git a/pkgs/development/cuda-modules/packages/nccl-tests.nix b/pkgs/development/cuda-modules/packages/nccl-tests.nix
diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
diff --git a/pkgs/development/cuda-modules/packages/saxpy/package.nix b/pkgs/development/cuda-modules/packages/saxpy/package.nix
diff --git a/pkgs/development/cuda-modules/tensorrt/releases.nix b/pkgs/development/cuda-modules/tensorrt/releases.nix
diff --git a/pkgs/test/cuda/default.nix b/pkgs/test/cuda/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/584554351e3cc3f4a70f057f6ab5724b80af9cc4.patch
