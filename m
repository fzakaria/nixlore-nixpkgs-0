From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hasktorch-CudaHashMap: build with CUDA
Date: Mon, 07 Dec 2026 23:06:28 +0000
Message-ID: <598994.patch.9cad42d56a3d@nixpkgs.nixlore.dev>
In-Reply-To: <598994@nixpkgs.nixlore.dev>
References: <598994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598994/commits/9cad42d56a3d0f448f65b1075d725b48a1a48dae
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-nix.nix     | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 98d9a6d7f1e8..9e114b4db495 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -252,6 +252,43 @@ builtins.intersectAttrs super {
     '';
   }) super.cuda;
 
+  # Setup.hs builds cbits/ with CMake, which would download CPM and cuCollections; use cuco
+  # from cudaPackages instead. Needs the CUDA build of libtorch, and a GPU for the tests.
+  hasktorch-CudaHashMap =
+    overrideCabal
+      (drv: {
+        postPatch = (drv.postPatch or "") + ''
+          substituteInPlace cbits/CMakeLists.txt \
+            --replace-fail 'include("''${CMAKE_CURRENT_SOURCE_DIR}/cmake/CPM.cmake")' 'find_package(cuco REQUIRED)' \
+            --replace-fail 'CPMAddPackage(' 'set(cucollections_unused' \
+            --replace-fail '"70;75;80;86;89;90"' '"${pkgs.cudaPackages.flags.cmakeCudaArchitecturesString}"'
+        '';
+        buildTools = (drv.buildTools or [ ]) ++ [
+          pkgs.cmake
+          pkgs.cudaPackages.cuda_nvcc
+          pkgs.autoAddDriverRunpath
+        ];
+        extraLibraries = (drv.extraLibraries or [ ]) ++ [
+          pkgs.cudaPackages.cuco
+          pkgs.cudaPackages.cccl
+        ];
+        configureFlags = (drv.configureFlags or [ ]) ++ [
+          "--extra-lib-dirs=${pkgs.cudaPackages.cuda_cudart}/lib/stubs"
+        ];
+        preConfigure = (drv.preConfigure or "") + ''
+          export LIBTORCH_HOME=${lib.getDev pkgs.libtorch-bin}
+        '';
+        doCheck = false;
+        broken = !pkgs.config.cudaSupport;
+      })
+      (
+        super.hasktorch-CudaHashMap.override {
+          cuda = pkgs.cudaPackages.cuda_cudart;
+          cudart = pkgs.cudaPackages.cuda_cudart;
+          nvrtc = pkgs.cudaPackages.cuda_nvrtc;
+        }
+      );
+
   # Compiles some C or C++ source which requires these headers
   VulkanMemoryAllocator = addExtraLibrary pkgs.vulkan-headers super.VulkanMemoryAllocator;
   vulkan-utils = addExtraLibrary pkgs.vulkan-headers super.vulkan-utils;
