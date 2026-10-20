From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cp2k: fix cuda runtime
Date: Tue, 20 Oct 2026 10:16:56 +0000
Message-ID: <576324.patch.2e20719ce05c@nixpkgs.nixlore.dev>
In-Reply-To: <576324@nixpkgs.nixlore.dev>
References: <576324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576324/commits/2e20719ce05ccce6bbf3b0be1d12d89c09876a6e
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cp2k/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
index 0f4533499cb4..2c9c2d1415ed 100644
--- a/pkgs/by-name/cp/cp2k/package.nix
+++ b/pkgs/by-name/cp/cp2k/package.nix
@@ -36,6 +36,7 @@
   toml-f,
   greenx,
   gmp,
+  addDriverRunpath,
   enableElpa ? false,
   elpa,
   cudaPackages,
@@ -168,6 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (gpuBackend == "cuda") [
     cudaPackages.cuda_nvcc
+    addDriverRunpath
   ];
 
   buildInputs = [
@@ -267,6 +269,14 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/cp2k
     cp -r ../data/* $out/share/cp2k
 
+    # Patch RPATH so libcuda.so.1 (NVIDIA driver) is found at runtime.
+    # Must run before wrapProgram, which renames the original ELF binary.
+    ${lib.optionalString (gpuBackend == "cuda") ''
+      for i in $out/bin/* $out/lib/*.so*; do
+        addDriverRunpath "$i" || true
+      done
+    ''}
+
     for i in $out/bin/*; do
       wrapProgram $i \
         --set-default CP2K_DATA_DIR $out/share/cp2k \
