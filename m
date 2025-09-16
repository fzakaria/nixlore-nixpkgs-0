From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haskellPackages: drop `libdevil` dependencies
Date: Tue, 16 Sep 2025 16:03:08 +0000
Message-ID: <443479.patch.95ab18db9b3a@nixpkgs.nixlore.dev>
In-Reply-To: <443479@nixpkgs.nixlore.dev>
References: <443479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443479/commits/95ab18db9b3a45a7807c5aae0b1516547eec590c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See <https://github.com/NixOS/cabal2nix/pull/671>.
---
 .../haskell-modules/hackage-packages.nix      | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 7dee0b5eb04b..6e19ecc97277 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -7410,7 +7410,7 @@ self: {
       mkDerivation,
       array,
       base,
-      libdevil,
+      IL,
     }:
     mkDerivation {
       pname = "Codec-Image-DevIL";
@@ -7420,12 +7420,12 @@ self: {
         array
         base
       ];
-      librarySystemDepends = [ libdevil ];
+      librarySystemDepends = [ IL ];
       description = "An FFI interface to the DevIL library";
       license = lib.licenses.bsd3;
       badPlatforms = lib.platforms.darwin;
     }
-  ) { inherit (pkgs) libdevil; };
+  ) { IL = null; };
 
   "Color" = callPackage (
     {
@@ -245500,7 +245500,7 @@ self: {
       convertible,
       deepseq,
       friday,
-      libdevil,
+      IL,
       transformers,
       vector,
     }:
@@ -245517,12 +245517,12 @@ self: {
         transformers
         vector
       ];
-      librarySystemDepends = [ libdevil ];
+      librarySystemDepends = [ IL ];
       description = "Uses the DevIL C library to read and write images from and to files and memory buffers";
       license = lib.licenses.lgpl3Only;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) libdevil; };
+  ) { IL = null; };
 
   "friday-juicypixels" = callPackage (
     {
@@ -548876,7 +548876,7 @@ self: {
       Codec-Image-DevIL,
       containers,
       haskell98,
-      libdevil,
+      IL,
       mtl,
       network,
       stm,
@@ -548899,12 +548899,12 @@ self: {
         stm
         X11
       ];
-      executableSystemDepends = [ libdevil ];
+      executableSystemDepends = [ IL ];
       description = "A photo viewer daemon application with remote controlling abilities";
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) libdevil; };
+  ) { IL = null; };
 
   "pvector" = callPackage (
     {
@@ -569782,7 +569782,7 @@ self: {
     {
       mkDerivation,
       base,
-      libdevil,
+      IL,
       repa,
       transformers,
     }:
@@ -569795,13 +569795,13 @@ self: {
         repa
         transformers
       ];
-      librarySystemDepends = [ libdevil ];
+      librarySystemDepends = [ IL ];
       description = "Support for image reading and writing of Repa arrays using in-place FFI calls";
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { inherit (pkgs) libdevil; };
+  ) { IL = null; };
 
   "repa-eval" = callPackage (
     { mkDerivation, base }:
@@ -737085,7 +737085,7 @@ self: {
     {
       mkDerivation,
       base,
-      libdevil,
+      IL,
       yarr,
     }:
     mkDerivation {
@@ -737096,12 +737096,12 @@ self: {
         base
         yarr
       ];
-      librarySystemDepends = [ libdevil ];
+      librarySystemDepends = [ IL ];
       description = "Image IO for Yarr library";
       license = lib.licenses.mit;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) libdevil; };
+  ) { IL = null; };
 
   "yasi" = callPackage (
     {
