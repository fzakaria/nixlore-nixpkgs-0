From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cudaPackages.cccl: move to a directory
Date: Thu, 12 Nov 2026 23:22:33 +0000
Message-ID: <587421.patch.1c6f85cf8f74@nixpkgs.nixlore.dev>
In-Reply-To: <587421@nixpkgs.nixlore.dev>
References: <587421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587421/commits/1c6f85cf8f740ca71fa516410da074486ac178d0
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/packages/cccl.nix            | 80 -------------------
 .../cuda-modules/packages/cccl/package.nix    | 80 +++++++++++++++++++
 2 files changed, 80 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/packages/cccl.nix
 create mode 100644 pkgs/development/cuda-modules/packages/cccl/package.nix

diff --git a/pkgs/development/cuda-modules/packages/cccl.nix b/pkgs/development/cuda-modules/packages/cccl.nix
deleted file mode 100644
index 292920bf0762..000000000000
--- a/pkgs/development/cuda-modules/packages/cccl.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  buildRedist,
-  cudaAtLeast,
-  cudaOlder,
-  lib,
-  fetchpatch,
-}:
-buildRedist {
-  redistName = "cuda";
-  pname = if cudaAtLeast "13.3" then "cccl" else "cuda_cccl";
-
-  # Restrict header-only packages to a single output.
-  # Also, when using multiple outputs (i.e., `out`, `dev`, and `include`), something isn't being patched correctly,
-  # so libnvshmem fails to build, complaining about being unable to find the thrust include directory. This is likely
-  # because the `dev` output contains the CMake configuration and is written to assume it will share a parent
-  # directory with the include directory rather than be in a separate output.
-  outputs = [ "out" ];
-
-  prePatch = lib.optionalString (cudaAtLeast "13.0") ''
-    nixLog "removing top-level $PWD/include/nv directory"
-    rm -rfv "$PWD/include/nv"
-    nixLog "un-nesting top-level $PWD/include/cccl directory"
-    mv -v "$PWD/include/cccl"/* "$PWD/include/"
-    nixLog "removing empty $PWD/include/cccl directory"
-    rmdir -v "$PWD/include/cccl"
-  '';
-
-  patches =
-    lib.optionals (cudaAtLeast "12.9" && cudaOlder "13.0") [
-      # Fix missing _CCCL_PP_SPLICE_WITH_IMPL20 in preprocessor.h
-      # https://github.com/NVIDIA/cccl/issues/4967
-      # https://github.com/NVIDIA/cccl/pull/4972
-      (fetchpatch {
-        name = "fix-missing-_CCCL_PP_SPLICE_WITH_IMPL20";
-        url = "https://github.com/NVIDIA/cccl/commit/2c2276d8b19d737cb16811ce2eb761030f472e60.patch";
-        stripLen = 1;
-        hash = "sha256-hYfMFsd7Y8CwuNGaPYG6uEB+lg1TmWSIIU5ToVMULKY=";
-      })
-    ]
-    ++ lib.optionals (cudaAtLeast "13.2" && cudaOlder "13.3") [
-      # Fix onnxruntime compilation error: https://github.com/microsoft/onnxruntime/issues/28023
-      # Backport: https://github.com/NVIDIA/cccl/pull/8771
-      (fetchpatch {
-        name = "fix-invalid-cpp-syntax";
-        url = "https://github.com/NVIDIA/cccl/commit/8e41eeabe54ab9ae48ad5640cfa7153b0a1071af.patch";
-        stripLen = 2;
-        extraPrefix = "include/";
-        hash = "sha256-eko1GSD2NPSLtbQ3diwgKMbuS6wU9lHDOajLJy5lBwM=";
-      })
-    ]
-    ++ lib.optionals (cudaAtLeast "13.4" && cudaOlder "13.5") [
-      # cuda::make_tma_descriptor checks the outermost box dimension instead of the innermost against the 16-byte
-      # requirement, rejecting valid descriptors; fixed in CCCL 3.5.0.
-      # Backport: https://github.com/NVIDIA/cccl/pull/10546
-      (fetchpatch {
-        name = "fix-make_tma_descriptor";
-        url = "https://github.com/NVIDIA/cccl/commit/c95095c8d5faf1d8e978057a4f5cc0c27bccab70.patch";
-        relative = "libcudacxx/include";
-        extraPrefix = "include/";
-        hash = "sha256-QmbzcRMHNX2PuUihaXNrbB2kWwAOUArC4OZ6v9+Tf/g=";
-      })
-    ];
-
-  # NVIDIA, in their wisdom, expect CCCL to be a directory inside include.
-  # https://github.com/NVIDIA/cutlass/blob/087c84df83d254b5fb295a7a408f1a1d554085cf/CMakeLists.txt#L773
-  postInstall = lib.optionalString (cudaAtLeast "13.0") ''
-    nixLog "creating alias for ''${!outputInclude:?}/include/cccl"
-    ln -srv "''${!outputInclude:?}/include" "''${!outputInclude:?}/include/cccl"
-  '';
-
-  meta = {
-    description = "Building blocks that make it easier to write safe and efficient CUDA C++ code";
-    longDescription = ''
-      The goal of CCCL is to provide CUDA C++ developers with building blocks that make it easier to write safe and
-      efficient code.
-    '';
-    homepage = "https://github.com/NVIDIA/cccl";
-    changelog = "https://github.com/NVIDIA/cccl/releases";
-  };
-}
diff --git a/pkgs/development/cuda-modules/packages/cccl/package.nix b/pkgs/development/cuda-modules/packages/cccl/package.nix
new file mode 100644
index 000000000000..292920bf0762
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cccl/package.nix
@@ -0,0 +1,80 @@
+{
+  buildRedist,
+  cudaAtLeast,
+  cudaOlder,
+  lib,
+  fetchpatch,
+}:
+buildRedist {
+  redistName = "cuda";
+  pname = if cudaAtLeast "13.3" then "cccl" else "cuda_cccl";
+
+  # Restrict header-only packages to a single output.
+  # Also, when using multiple outputs (i.e., `out`, `dev`, and `include`), something isn't being patched correctly,
+  # so libnvshmem fails to build, complaining about being unable to find the thrust include directory. This is likely
+  # because the `dev` output contains the CMake configuration and is written to assume it will share a parent
+  # directory with the include directory rather than be in a separate output.
+  outputs = [ "out" ];
+
+  prePatch = lib.optionalString (cudaAtLeast "13.0") ''
+    nixLog "removing top-level $PWD/include/nv directory"
+    rm -rfv "$PWD/include/nv"
+    nixLog "un-nesting top-level $PWD/include/cccl directory"
+    mv -v "$PWD/include/cccl"/* "$PWD/include/"
+    nixLog "removing empty $PWD/include/cccl directory"
+    rmdir -v "$PWD/include/cccl"
+  '';
+
+  patches =
+    lib.optionals (cudaAtLeast "12.9" && cudaOlder "13.0") [
+      # Fix missing _CCCL_PP_SPLICE_WITH_IMPL20 in preprocessor.h
+      # https://github.com/NVIDIA/cccl/issues/4967
+      # https://github.com/NVIDIA/cccl/pull/4972
+      (fetchpatch {
+        name = "fix-missing-_CCCL_PP_SPLICE_WITH_IMPL20";
+        url = "https://github.com/NVIDIA/cccl/commit/2c2276d8b19d737cb16811ce2eb761030f472e60.patch";
+        stripLen = 1;
+        hash = "sha256-hYfMFsd7Y8CwuNGaPYG6uEB+lg1TmWSIIU5ToVMULKY=";
+      })
+    ]
+    ++ lib.optionals (cudaAtLeast "13.2" && cudaOlder "13.3") [
+      # Fix onnxruntime compilation error: https://github.com/microsoft/onnxruntime/issues/28023
+      # Backport: https://github.com/NVIDIA/cccl/pull/8771
+      (fetchpatch {
+        name = "fix-invalid-cpp-syntax";
+        url = "https://github.com/NVIDIA/cccl/commit/8e41eeabe54ab9ae48ad5640cfa7153b0a1071af.patch";
+        stripLen = 2;
+        extraPrefix = "include/";
+        hash = "sha256-eko1GSD2NPSLtbQ3diwgKMbuS6wU9lHDOajLJy5lBwM=";
+      })
+    ]
+    ++ lib.optionals (cudaAtLeast "13.4" && cudaOlder "13.5") [
+      # cuda::make_tma_descriptor checks the outermost box dimension instead of the innermost against the 16-byte
+      # requirement, rejecting valid descriptors; fixed in CCCL 3.5.0.
+      # Backport: https://github.com/NVIDIA/cccl/pull/10546
+      (fetchpatch {
+        name = "fix-make_tma_descriptor";
+        url = "https://github.com/NVIDIA/cccl/commit/c95095c8d5faf1d8e978057a4f5cc0c27bccab70.patch";
+        relative = "libcudacxx/include";
+        extraPrefix = "include/";
+        hash = "sha256-QmbzcRMHNX2PuUihaXNrbB2kWwAOUArC4OZ6v9+Tf/g=";
+      })
+    ];
+
+  # NVIDIA, in their wisdom, expect CCCL to be a directory inside include.
+  # https://github.com/NVIDIA/cutlass/blob/087c84df83d254b5fb295a7a408f1a1d554085cf/CMakeLists.txt#L773
+  postInstall = lib.optionalString (cudaAtLeast "13.0") ''
+    nixLog "creating alias for ''${!outputInclude:?}/include/cccl"
+    ln -srv "''${!outputInclude:?}/include" "''${!outputInclude:?}/include/cccl"
+  '';
+
+  meta = {
+    description = "Building blocks that make it easier to write safe and efficient CUDA C++ code";
+    longDescription = ''
+      The goal of CCCL is to provide CUDA C++ developers with building blocks that make it easier to write safe and
+      efficient code.
+    '';
+    homepage = "https://github.com/NVIDIA/cccl";
+    changelog = "https://github.com/NVIDIA/cccl/releases";
+  };
+}
