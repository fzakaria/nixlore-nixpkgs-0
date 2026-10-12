From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torch: add rdma-core to the runpath for TensorPipe
Date: Mon, 12 Oct 2026 15:15:42 +0000
Message-ID: <573245.patch.421d8d680ee8@nixpkgs.nixlore.dev>
In-Reply-To: <573245@nixpkgs.nixlore.dev>
References: <573245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573245/commits/421d8d680ee8c371786160c3f4c5140235136281
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TensorPipe, the transport behind torch.distributed.rpc, dlopens
libibverbs.so.1 for its InfiniBand transport (TP_ENABLE_IBV) and, with
CUDA, its GPUDirect RDMA channel (TP_ENABLE_CUDA_GDR). Both are built by
default on Linux, but torch never links libibverbs, so without it on the
runpath the dlopen fails and both silently stay unavailable.

postPatchelfPhase iterated `$extraRunpaths`, which under
__structuredAttrs expands to the first element of the array only. That
went unnoticed while libnvrtc was the only entry; iterate over the whole
array instead.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 .../python-modules/torch/source/default.nix            | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 813bda09d196..a7bca6b0b8d4 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -52,6 +52,7 @@
   pybind11,
   pkg-config,
   removeReferencesTo,
+  rdma-core,
 
   # buildInputs
   openssl,
@@ -760,11 +761,16 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   #
   # This is a quick hack to add `libnvrtc` to the runpath so that torch can find
   # it when it is needed at runtime.
-  extraRunpaths = lib.optionals cudaSupport [ "${lib.getLib cudaPackages.cuda_nvrtc}/lib" ];
+  extraRunpaths =
+    lib.optionals cudaSupport [ "${lib.getLib cudaPackages.cuda_nvrtc}/lib" ]
+    # TensorPipe (torch.distributed.rpc) dlopens libibverbs.so.1 for its InfiniBand transport (TP_ENABLE_IBV) and, with
+    # CUDA, its GPUDirect RDMA channel (TP_ENABLE_CUDA_GDR); both are built by default on Linux and are silently
+    # unavailable when the library can't be found.
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ "${lib.getLib rdma-core}/lib" ];
   postPhases = lib.optionals stdenv.hostPlatform.isLinux [ "postPatchelfPhase" ];
   postPatchelfPhase = ''
     while IFS= read -r -d $'\0' elf ; do
-      for extra in $extraRunpaths ; do
+      for extra in "''${extraRunpaths[@]}" ; do
         echo patchelf "$elf" --add-rpath "$extra" >&2
         patchelf "$elf" --add-rpath "$extra"
       done
