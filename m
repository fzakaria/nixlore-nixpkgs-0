From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.torch: explicit set feature variables
Date: Sat, 12 Sep 2026 22:41:50 +0000
Message-ID: <562708.patch.fc7c3233e910@nixpkgs.nixlore.dev>
In-Reply-To: <562708@nixpkgs.nixlore.dev>
References: <562708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562708/commits/fc7c3233e91037c95d3d9f59529e310feba73b10
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By explicitly specifying whether we use CUDA etc., the configure phase
is a little quicker by default because CMake no longer spends copious
amounts of time to check for unsupported features.
---
 .../python-modules/torch/source/default.nix          | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 9c90de4f9591..32b2dcbbfdc9 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -468,6 +468,17 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
     USE_NVSHMEM = setBool withNvshmem;
 
+    USE_VULKAN = setBool vulkanSupport;
+    USE_CUDA = setBool cudaSupport;
+    USE_ROCM = setBool rocmSupport;
+    USE_MAGMA = setBool (cudaSupport || rocmSupport);
+    USE_MPI = setBool MPISupport;
+    # Not supported by this package at the moment.
+    USE_OPENCL = setBool false;
+
+    # Can't use ccache in the sandbox
+    USE_CCACHE = setBool false;
+
     # Set the correct Python library path, broken since
     # https://github.com/pytorch/pytorch/commit/3d617333e
     PYTHON_LIB_REL_PATH = "${placeholder "out"}/${python.sitePackages}";
@@ -484,7 +495,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
         "-Wno-error=incompatible-pointer-types"
       ]
     );
-    USE_VULKAN = setBool vulkanSupport;
   }
   // lib.optionalAttrs vulkanSupport {
     VULKAN_SDK = shaderc.bin;
