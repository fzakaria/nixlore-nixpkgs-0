From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] cudaPackages.nccl-ep: remove cuda_nvcc reference
Date: Wed, 14 Oct 2026 12:35:04 +0000
Message-ID: <573995.patch.cf4841888934@nixpkgs.nixlore.dev>
In-Reply-To: <573995@nixpkgs.nixlore.dev>
References: <573995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573995/commits/cf4841888934b5b76241791461d994127276a1f6
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops cuda_nvcc and its host toolchain (~1GB) from the closure.

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/development/cuda-modules/packages/nccl-ep.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/nccl-ep.nix b/pkgs/development/cuda-modules/packages/nccl-ep.nix
index 91523468cf58..79e5fc0263e6 100644
--- a/pkgs/development/cuda-modules/packages/nccl-ep.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-ep.nix
@@ -9,6 +9,7 @@
   # nativeBuildInputs
   autoAddDriverRunpath,
   cuda_nvcc,
+  removeReferencesTo,
   which,
 
   # buildInputs
@@ -40,6 +41,7 @@ backendStdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoAddDriverRunpath
     cuda_nvcc
+    removeReferencesTo
     which
   ];
 
@@ -76,6 +78,12 @@ backendStdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # nvcc leaves its library path in the device code, see cudaPackages.nccl.
+  postFixup = ''
+    remove-references-to -t "${lib.getBin cuda_nvcc}" "$out"/lib/libnccl_ep.{so.*,a}
+  '';
+  disallowedRequisites = [ (lib.getBin cuda_nvcc) ];
+
   meta = {
     description = "Expert-parallelism (MoE dispatch/combine) extension library for NCCL";
     homepage = "https://github.com/NVIDIA/nccl/blob/master/contrib/nccl_ep/README.md";
