From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] cudaPackages_{12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Mon, 18 Aug 2025 20:50:35 +0000
Message-ID: <434827.patch.1bcb29135a39@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827/commits/1bcb29135a399074b023c47f9be4da7ac6b1f2bc
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/cuda.section.md      |    6 +-
 doc/release-notes/rl-2511.section.md          |    2 +-
 .../cuda-modules/_cuda/db/bootstrap/cuda.nix  |   10 -
 .../cuda-modules/_cuda/db/bootstrap/nvcc.nix  |   82 +-
 .../cuda-modules/_cuda/fixups/cuda_gdb.nix    |    8 +-
 .../cuda-modules/_cuda/fixups/cuda_nvcc.nix   |    8 -
 .../cuda-modules/_cuda/fixups/libcusolver.nix |   19 +-
 .../_cuda/fixups/nsight_compute.nix           |    7 -
 .../cuda-modules/cuda-samples/extension.nix   |   31 -
 .../cuda-modules/cuda-samples/generic.nix     |   70 -
 .../cuda-modules/cuda/extension.nix           |    6 -
 .../cuda/manifests/feature_12.0.1.json        | 1622 ----------------
 .../cuda/manifests/feature_12.1.1.json        | 1622 ----------------
 .../cuda/manifests/feature_12.2.2.json        | 1600 ----------------
 .../cuda/manifests/feature_12.3.2.json        | 1316 -------------
 .../cuda/manifests/feature_12.4.1.json        | 1674 -----------------
 .../cuda/manifests/feature_12.5.1.json        | 1374 --------------
 .../cuda/manifests/redistrib_12.0.1.json      | 1127 -----------
 .../cuda/manifests/redistrib_12.1.1.json      | 1127 -----------
 .../cuda/manifests/redistrib_12.2.2.json      | 1151 ------------
 .../cuda/manifests/redistrib_12.3.2.json      |  971 ----------
 .../cuda/manifests/redistrib_12.4.1.json      | 1205 ------------
 .../cuda/manifests/redistrib_12.5.1.json      | 1025 ----------
 .../cuda-modules/cudatoolkit/default.nix      |    6 +-
 .../cuda-modules/cudnn/releases.nix           |   14 -
 .../cuda-modules/cutensor/extension.nix       |    5 -
 .../cutensor/manifests/feature_1.3.3.json     |   44 -
 .../cutensor/manifests/feature_1.4.0.json     |   44 -
 .../cutensor/manifests/feature_1.5.0.json     |   44 -
 .../cutensor/manifests/feature_1.6.2.json     |   44 -
 .../cutensor/manifests/feature_1.7.0.json     |   44 -
 .../cutensor/manifests/redistrib_1.3.3.json   |   32 -
 .../cutensor/manifests/redistrib_1.4.0.json   |   32 -
 .../cutensor/manifests/redistrib_1.5.0.json   |   32 -
 .../cutensor/manifests/redistrib_1.6.2.json   |   32 -
 .../cutensor/manifests/redistrib_1.7.0.json   |   32 -
 .../cuda-modules/tensorrt/releases.nix        |   24 -
 .../jax-cuda12-pjrt/default.nix               |    3 +-
 .../jax-cuda12-plugin/default.nix             |    3 +-
 .../python-modules/tensorrt/default.nix       |   14 +-
 pkgs/test/cuda/default.nix                    |    7 -
 pkgs/top-level/aliases.nix                    |    6 +
 pkgs/top-level/all-packages.nix               |    6 -
 pkgs/top-level/cuda-packages.nix              |   11 +-
 44 files changed, 28 insertions(+), 16514 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/cuda-samples/extension.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda-samples/generic.nix
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.3.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.4.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.5.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.3.2.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.1.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.5.1.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json
 delete mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json

[nixlore: this patch is 557271 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix
diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/nvcc.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/nvcc.nix
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cuda_gdb.nix b/pkgs/development/cuda-modules/_cuda/fixups/cuda_gdb.nix
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/cuda_nvcc.nix b/pkgs/development/cuda-modules/_cuda/fixups/cuda_nvcc.nix
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/libcusolver.nix b/pkgs/development/cuda-modules/_cuda/fixups/libcusolver.nix
diff --git a/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix b/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
diff --git a/pkgs/development/cuda-modules/cuda-samples/extension.nix b/pkgs/development/cuda-modules/cuda-samples/extension.nix
diff --git a/pkgs/development/cuda-modules/cuda-samples/generic.nix b/pkgs/development/cuda-modules/cuda-samples/generic.nix
diff --git a/pkgs/development/cuda-modules/cuda/extension.nix b/pkgs/development/cuda-modules/cuda/extension.nix
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.0.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.1.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.2.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.3.2.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.3.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.4.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.4.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.5.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.5.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.0.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.1.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.2.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.3.2.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.3.2.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.5.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.5.1.json
diff --git a/pkgs/development/cuda-modules/cudatoolkit/default.nix b/pkgs/development/cuda-modules/cudatoolkit/default.nix
diff --git a/pkgs/development/cuda-modules/cudnn/releases.nix b/pkgs/development/cuda-modules/cudnn/releases.nix
diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.3.3.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.4.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.5.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.6.2.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_1.7.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.3.3.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.4.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.5.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.6.2.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_1.7.0.json
diff --git a/pkgs/development/cuda-modules/tensorrt/releases.nix b/pkgs/development/cuda-modules/tensorrt/releases.nix
diff --git a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
diff --git a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
diff --git a/pkgs/test/cuda/default.nix b/pkgs/test/cuda/default.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1bcb29135a399074b023c47f9be4da7ac6b1f2bc.patch
