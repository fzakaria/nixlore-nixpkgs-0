From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.cuda_compat: return `null` on unsupported platforms
Date: Wed, 23 Sep 2026 19:02:28 +0000
Message-ID: <566290.patch.c332a3e96fba@nixpkgs.nixlore.dev>
In-Reply-To: <566290@nixpkgs.nixlore.dev>
References: <566290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566290/commits/c332a3e96fba8bd1e4492f1dbe1c27007ccc2a74
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build issues on non-Jetson `aarch64-linux` systems.
---
 .../cuda-modules/packages/cuda_compat.nix     | 53 +++++++++++++------
 1 file changed, 36 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_compat.nix b/pkgs/development/cuda-modules/packages/cuda_compat.nix
index 09f04f143322..bf17bdc25075 100644
--- a/pkgs/development/cuda-modules/packages/cuda_compat.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_compat.nix
@@ -1,20 +1,39 @@
-{ buildRedist }:
-buildRedist {
-  redistName = "cuda";
-  pname = "cuda_compat";
+{
+  backendStdenv,
+  buildRedist,
+  manifests,
+}:
 
-  # NOTE: Using multiple outputs with symlinks causes build cycles.
-  # To avoid that (and troubleshooting why), we just use a single output.
-  outputs = [ "out" ];
+let
+  cudaCompatManifestEntry = manifests.cuda.cuda_compat or null;
+  cudaCompatIsUnsupported =
+    cudaCompatManifestEntry == null
+    || !(
+      cudaCompatManifestEntry ? ${backendStdenv.hostRedistSystem}
+      || cudaCompatManifestEntry ? source
+      || cudaCompatManifestEntry ? linux-all
+    );
+in
 
-  autoPatchelfIgnoreMissingDeps = [
-    "libnvdla_runtime.so"
-    "libnvrm_gpu.so"
-    "libnvrm_mem.so"
-  ];
+if cudaCompatIsUnsupported then
+  null
+else
+  buildRedist {
+    redistName = "cuda";
+    pname = "cuda_compat";
 
-  meta = {
-    description = "Provides minor version forward compatibility for the CUDA runtime";
-    homepage = "https://docs.nvidia.com/deploy/cuda-compatibility";
-  };
-}
+    # NOTE: Using multiple outputs with symlinks causes build cycles.
+    # To avoid that (and troubleshooting why), we just use a single output.
+    outputs = [ "out" ];
+
+    autoPatchelfIgnoreMissingDeps = [
+      "libnvdla_runtime.so"
+      "libnvrm_gpu.so"
+      "libnvrm_mem.so"
+    ];
+
+    meta = {
+      description = "Provides minor version forward compatibility for the CUDA runtime";
+      homepage = "https://docs.nvidia.com/deploy/cuda-compatibility";
+    };
+  }
