From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/99] cudaPackages.cudss: init at 0.6.0
Date: Thu, 28 Aug 2025 00:23:44 +0000
Message-ID: <437723.patch.7d7182b1fb33@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/7d7182b1fb3378ab8e57187c7a88687d9163f44f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../_cuda/manifests/cudss/README.md           |  5 ++
 .../manifests/cudss/redistrib_0.6.0.json      | 46 +++++++++++++
 .../cuda-modules/packages/libcudss.nix        | 68 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  4 ++
 4 files changed, 123 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudss/README.md
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.6.0.json
 create mode 100644 pkgs/development/cuda-modules/packages/libcudss.nix

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudss/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cudss/README.md
new file mode 100644
index 000000000000..95d44eaba298
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cudss/README.md
@@ -0,0 +1,5 @@
+# cudss
+
+Link: <https://developer.download.nvidia.com/compute/cudss/redist/>
+
+Requirements: <https://docs.nvidia.com/cuda/cudss/release_notes.html>
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.6.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.6.0.json
new file mode 100644
index 000000000000..778d938e3db7
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.6.0.json
@@ -0,0 +1,46 @@
+{
+    "release_date": "2025-06-16",
+    "release_label": "0.6.0",
+    "release_product": "cudss",
+    "libcudss": {
+        "name": "NVIDIA cuDSS library",
+        "license": "cuDSS library",
+        "license_path": "libcudss/LICENSE.txt",
+        "version": "0.6.0.5",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcudss/linux-x86_64/libcudss-linux-x86_64-0.6.0.5_cuda12-archive.tar.xz",
+                "sha256": "159ce1d4e3e4bba13b0bd15cf943e44b869c53b7a94f9bac980768c927f02e75",
+                "md5": "4ac17f5b35a4ecc550c4d7c479a5c5b5",
+                "size": "68957176"
+            }
+        },
+        "cuda_variant": [
+            "12"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcudss/linux-sbsa/libcudss-linux-sbsa-0.6.0.5_cuda12-archive.tar.xz",
+                "sha256": "b56cd0841c543bb81b2665063967f56cf3a3a22a445ddf1642c7f765f2059b42",
+                "md5": "490582492aceea286eb6d961d1a55beb",
+                "size": "68786208"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "libcudss/windows-x86_64/libcudss-windows-x86_64-0.6.0.5_cuda12-archive.zip",
+                "sha256": "45319317d9f67fecc9af7e5cf162cb46111f5d35b06871c147fa8f030d7cecc5",
+                "md5": "c1036a4cbadc7b201e08acaac13fcac6",
+                "size": "50807624"
+            }
+        },
+        "linux-aarch64": {
+            "cuda12": {
+                "relative_path": "libcudss/linux-aarch64/libcudss-linux-aarch64-0.6.0.5_cuda12-archive.tar.xz",
+                "sha256": "e6f5d5122d735f9dbfd42c9eaba067a557a5613ee4a6001806935de11aff4b09",
+                "md5": "34fd4b0843da02ebaa76f5711e1b63de",
+                "size": "32347256"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/libcudss.nix b/pkgs/development/cuda-modules/packages/libcudss.nix
new file mode 100644
index 000000000000..6dc547d592bd
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/libcudss.nix
@@ -0,0 +1,68 @@
+{
+  buildRedist,
+  lib,
+  libcublas,
+  mpi,
+  nccl,
+}:
+buildRedist {
+  redistName = "cudss";
+  pname = "libcudss";
+
+  outputs = [
+    "out"
+    "dev"
+    "include"
+    "lib"
+    "static"
+  ];
+
+  buildInputs = [
+    libcublas
+  ]
+  # MPI brings in NCCL dependency by way of UCC/UCX.
+  ++ lib.optionals nccl.meta.available [
+    mpi
+    nccl
+  ];
+
+  # Update the CMake configurations
+  postFixup = ''
+    pushd "''${!outputDev:?}/lib/cmake/cudss" >/dev/null
+
+    nixLog "patching $PWD/cudss-config.cmake to fix relative paths"
+    substituteInPlace "$PWD/cudss-config.cmake" \
+      --replace-fail \
+        'get_filename_component(PACKAGE_PREFIX_DIR "''${CMAKE_CURRENT_LIST_DIR}/../../../../" ABSOLUTE)' \
+        "" \
+      --replace-fail \
+        'file(REAL_PATH "../../" _cudss_search_prefix BASE_DIRECTORY "''${_cudss_cmake_config_realpath}")' \
+        "set(_cudss_search_prefix \"''${!outputDev:?}/lib;''${!outputLib:?}/lib;''${!outputInclude:?}/include\")"
+
+    nixLog "patching $PWD/cudss-static-targets.cmake to fix INTERFACE_LINK_DIRECTORIES for cublas"
+    sed -Ei \
+      's|INTERFACE_LINK_DIRECTORIES "/usr/local/cuda.*/lib64"|INTERFACE_LINK_DIRECTORIES "${lib.getLib libcublas}/lib"|g' \
+      "$PWD/cudss-static-targets.cmake"
+    if grep -Eq 'INTERFACE_LINK_DIRECTORIES "/usr/local/cuda.*/lib64"' "$PWD/cudss-static-targets.cmake"; then
+      nixErrorLog "failed to patch $PWD/cudss-static-targets.cmake"
+      exit 1
+    fi
+
+    nixLog "patching $PWD/cudss-static-targets-release.cmake to fix the path to the static library"
+    substituteInPlace "$PWD/cudss-static-targets-release.cmake" \
+      --replace-fail \
+        '"''${cudss_LIBRARY_DIR}/libcudss_static.a"' \
+        "\"''${!outputStatic:?}/lib/libcudss_static.a\""
+
+    popd >/dev/null
+  '';
+
+  meta = {
+    description = "Library of GPU-accelerated linear solvers with sparse matrices";
+    longDescription = ''
+      NVIDIA cuDSS (Preview) is a library of GPU-accelerated linear solvers with sparse matrices.
+    '';
+    homepage = "https://developer.nvidia.com/cudss";
+    changelog = "https://docs.nvidia.com/cuda/cudss/release_notes.html";
+  };
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 0e360dfad2c9..e0343c662839 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -28,6 +28,7 @@ in
       cublasmp = "0.6.0";
       cuda = "12.6.3";
       cudnn = "9.13.0";
+      cudss = "0.6.0";
       cusparselt = "0.6.3";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -41,6 +42,7 @@ in
       cublasmp = "0.6.0";
       cuda = "12.8.1";
       cudnn = "9.13.0";
+      cudss = "0.6.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -54,6 +56,7 @@ in
       cublasmp = "0.6.0";
       cuda = "12.9.1";
       cudnn = "9.13.0";
+      cudss = "0.6.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -67,6 +70,7 @@ in
       cublasmp = "0.6.0";
       cuda = "13.0.2";
       cudnn = "9.13.0";
+      cudss = "0.6.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
