From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ucc: remove cuda_nvcc reference
Date: Wed, 14 Oct 2026 12:35:03 +0000
Message-ID: <573995.patch.bf30edbbfce4@nixpkgs.nixlore.dev>
In-Reply-To: <573995@nixpkgs.nixlore.dev>
References: <573995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573995/commits/bf30edbbfce4a9213d0f7316ff5cfd8e601b5b59
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops cuda_nvcc and its host toolchain from the closure of ucc (1.25GB -> 0.57GB) and openmpi (1.44GB -> 0.76GB).

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/uc/ucc/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
index 23937dba5dc8..423996311f47 100644
--- a/pkgs/by-name/uc/ucc/package.nix
+++ b/pkgs/by-name/uc/ucc/package.nix
@@ -6,6 +6,7 @@ inputs@{
   fetchFromGitHub,
   lib,
   libtool,
+  removeReferencesTo,
   stdenv,
   ucx,
   # Configuration options
@@ -72,7 +73,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     automake
     libtool
   ]
-  ++ optionals enableCuda [ cuda_nvcc ];
+  ++ optionals enableCuda [
+    cuda_nvcc
+    removeReferencesTo
+  ];
 
   buildInputs = [
     ucx
@@ -114,6 +118,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     find "$out/lib/" -name "*.la" -exec rm -f \{} \;
 
     moveToOutput bin/ucc_info "$dev"
+  ''
+  # nvcc leaves its library path in the device code, see cudaPackages.nccl.
+  + lib.optionalString enableCuda ''
+    remove-references-to -t "${lib.getBin cuda_nvcc}" "$out"/lib/ucc/*.so.*
   '';
 
   meta = {
