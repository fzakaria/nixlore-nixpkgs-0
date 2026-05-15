From: "EndCredits" <admin@endcredits.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blast: Add optional OpenMP dependency for Darwin builds
Date: Fri, 15 May 2026 08:50:33 +0000
Message-ID: <520365.patch.a6fbaa1536b3@nixpkgs.nixlore.dev>
In-Reply-To: <520365@nixpkgs.nixlore.dev>
References: <520365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520365/commits/a6fbaa1536b302228f8e203b7150bea9886098b8
X-GitHub-Login: EndCredits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Although macOS clang automatically detects -fopenmp,
  the lack of libomp in the nix sandbox prevents it from passing
  the linking test correctly.

* Provide this lib on the Darwin platform build to fix build.

Signed-off-by: EndCredits <admin@endcredits.cc>
---
 pkgs/by-name/bl/blast/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blast/package.nix b/pkgs/by-name/bl/blast/package.nix
index e838649f517e..7096ef83ed36 100644
--- a/pkgs/by-name/bl/blast/package.nix
+++ b/pkgs/by-name/bl/blast/package.nix
@@ -11,6 +11,7 @@
   coreutils,
   curl,
   sqlite,
+  llvmPackages,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "blast";
@@ -103,6 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     bzip2
     sqlite
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    llvmPackages.openmp
   ];
 
   strictDeps = true;
@@ -128,9 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://blast.ncbi.nlm.nih.gov/Blast.cgi";
     license = lib.licenses.publicDomain;
 
-    # Version 2.10.0 fails on Darwin
-    # See https://github.com/NixOS/nixpkgs/pull/61430
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
     maintainers = with lib.maintainers; [
       luispedro
       mulatta
