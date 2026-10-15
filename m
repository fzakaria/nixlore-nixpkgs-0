From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cudaPackages.libnvshmem: disallow cuda_nvcc as a runtime dependency
Date: Thu, 15 Oct 2026 19:15:16 +0000
Message-ID: <574566.patch.9b8fb0e70fe9@nixpkgs.nixlore.dev>
In-Reply-To: <574566@nixpkgs.nixlore.dev>
References: <574566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574566/commits/9b8fb0e70fe9c28b4b5ec482416cd1f1416cea1f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the nvlink wrapper in cuda_nvcc, neither libnvshmem's device code
nor its ucx and openmpi dependencies refer to cuda_nvcc any more, so
check that it isn't a runtime dependency, as nccl and gdrcopy do.
remove-references-to is still needed for NVSHMEM_BUILD_VARS, which
records CUDA_HOME.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/cuda-modules/packages/libnvshmem.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index 778096301ed3..0673666fbe1e 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -235,8 +235,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     # diagnostic banner that nvshmem-info and init.cu only print. Nix still counts the store paths, so
     # build-only inputs become runtime dependencies -- and the banner is substituted into an installed
     # header, so consumers inherit them too. Only the dev outputs and nvcc are stripped: gdrcopy and
-    # mpi appear in the same string but are genuine runtime dependencies. No disallowedRequisites
-    # guard here, unlike nccl and gdrcopy, because ucx and openmpi pull nvcc in on their own.
+    # mpi appear in the same string but are genuine runtime dependencies.
     + ''
       nixLog "removing build-time references baked into NVSHMEM_BUILD_VARS"
       remove-references-to ${
@@ -254,6 +253,9 @@ backendStdenv.mkDerivation (finalAttrs: {
         "$out"/share/src/*/include/non_abi/nvshmem_version.h
     '';
 
+  # C.f. remove-references-to above, and cuda_nvcc's nvlink wrapper for the device code.
+  disallowedRequisites = [ (getBin cuda_nvcc) ];
+
   doCheck = false;
 
   passthru = {
