From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.bitsandbytes: remove cuda_nvcc reference
Date: Wed, 14 Oct 2026 12:35:06 +0000
Message-ID: <573995.patch.79222f66b59a@nixpkgs.nixlore.dev>
In-Reply-To: <573995@nixpkgs.nixlore.dev>
References: <573995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573995/commits/79222f66b59a065f3a66c6fd351ca39ecb8fad2a
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closure still has cuda_nvcc through torch.dev and triton; this only removes the library's own reference.

Assisted-by: Claude:claude-opus-5-5
---
 .../python-modules/bitsandbytes/default.nix           | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index d12daced7169..848de0faee50 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   gitUpdater,
+  removeReferencesTo,
 
   cmake,
 
@@ -119,6 +120,7 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
+    removeReferencesTo
   ]
   ++ lib.optionals rocmSupport [
     rocmPackages.clr
@@ -183,6 +185,15 @@ buildPythonPackage (finalAttrs: {
     cd .. # leave /build/source/build
   '';
 
+  # nvcc leaves its library and host compiler paths in the device code, see cudaPackages.nccl.
+  postFixup = lib.optionalString cudaSupport ''
+    find "$out" -name 'libbitsandbytes_cuda*.so' -exec remove-references-to \
+      -t ${cuda-native-redist} \
+      -t ${lib.getBin cudaPackages.cuda_nvcc} \
+      -t ${cudaPackages.backendStdenv.cc.cc} \
+      '{}' +
+  '';
+
   dependencies = [
     scipy
     torch
