From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hashcat: 6.2.6 -> 7.0.0
Date: Sun, 03 Aug 2025 10:53:00 +0000
Message-ID: <430594.patch.a2cca0b0f5b5@nixpkgs.nixlore.dev>
In-Reply-To: <430594@nixpkgs.nixlore.dev>
References: <430594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430594/commits/a2cca0b0f5b5ca7968cda840d4f41ba223c73368
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashcat/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hashcat/package.nix b/pkgs/by-name/ha/hashcat/package.nix
index ddc90d75be08..32ff3f62315c 100644
--- a/pkgs/by-name/ha/hashcat/package.nix
+++ b/pkgs/by-name/ha/hashcat/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   addDriverRunpath,
   config,
-  cudaPackages_12_4 ? { },
+  cudaPackages ? { },
   cudaSupport ? config.cudaSupport,
   fetchurl,
   makeWrapper,
@@ -13,6 +13,7 @@
   xxHash,
   zlib,
   libiconv,
+  sse2neon,
 }:
 
 stdenv.mkDerivation rec {
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
     opencl-headers
     xxHash
     zlib
+    sse2neon
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
@@ -83,7 +85,7 @@ stdenv.mkDerivation rec {
           "${ocl-icd}/lib"
         ]
         ++ lib.optionals cudaSupport [
-          "${cudaPackages_12_4.cudatoolkit}/lib"
+          "${cudaPackages.cudatoolkit}/lib"
         ]
       );
     in
