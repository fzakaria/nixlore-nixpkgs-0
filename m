From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/35] cudaPackages.libcudss: assert supported capabilities and support platforms without NCCL
Date: Sun, 04 Oct 2026 14:24:52 +0000
Message-ID: <570160.patch.9e4aa7a02ff8@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/9e4aa7a02ff8c65a788a0771339618b2acd1f65b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The communication layers are loaded at runtime only when requested, so
ignore their missing dependencies when NCCL is unavailable (e.g., Jetson
Orin with CUDA 13).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/packages/libcudss.nix        | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libcudss.nix b/pkgs/development/cuda-modules/packages/libcudss.nix
index 6dc547d592bd..a74d688caffa 100644
--- a/pkgs/development/cuda-modules/packages/libcudss.nix
+++ b/pkgs/development/cuda-modules/packages/libcudss.nix
@@ -1,4 +1,5 @@
 {
+  backendStdenv,
   buildRedist,
   lib,
   libcublas,
@@ -21,11 +22,30 @@ buildRedist {
     libcublas
   ]
   # MPI brings in NCCL dependency by way of UCC/UCX.
+  # NOTE: NVIDIA builds the MPI communication layer against OpenMPI 4.x:
+  # https://docs.nvidia.com/cuda/cudss/index.html
   ++ lib.optionals nccl.meta.available [
     mpi
     nccl
   ];
 
+  # NCCL is not available on all platforms (e.g., Jetson Orin), and we only provide MPI and NCCL together; the
+  # communication layers which require them are loaded at runtime only when requested.
+  autoPatchelfIgnoreMissingDeps = lib.optionals (!nccl.meta.available) [
+    "libmpi.so.40"
+    "libnccl.so.2"
+  ];
+
+  # https://docs.nvidia.com/cuda/cudss/index.html
+  platformAssertions = [
+    {
+      message =
+        "cuDSS supports CUDA compute capabilities 6.0 and newer"
+        + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
+      assertion = lib.all (lib.flip lib.versionAtLeast "6.0") backendStdenv.cudaCapabilities;
+    }
+  ];
+
   # Update the CMake configurations
   postFixup = ''
     pushd "''${!outputDev:?}/lib/cmake/cudss" >/dev/null
