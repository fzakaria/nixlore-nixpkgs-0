From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imageio: update optional-dependencies
Date: Fri, 09 Oct 2026 17:30:43 +0000
Message-ID: <572195.patch.6d2a0ee8f1b4@nixpkgs.nixlore.dev>
In-Reply-To: <572195@nixpkgs.nixlore.dev>
References: <572195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572195/commits/6d2a0ee8f1b4ec651db463d691df6635f761ab22
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 .../python-modules/imageio/default.nix        | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index e17a1fd0a62f..d8f0d7fe0ce0 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -18,13 +18,17 @@
   # optional-dependencies
   astropy,
   av,
+  fsspec,
+  gdal,
   imageio-ffmpeg,
+  itk,
   pillow-heif,
   psutil,
+  pydicom,
+  rawpy,
   tifffile,
 
   # tests
-  fsspec,
   gitMinimal,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
@@ -74,27 +78,33 @@ buildPythonPackage rec {
       psutil
     ];
     fits = lib.optionals (!isPyPy) [ astropy ];
-    freeimage = [ ];
+    freeimage = [ fsspec ] ++ fsspec.optional-dependencies.http;
+    gdal = [ gdal ];
+    itk = [ itk ];
     lytro = [ ];
     numpy = [ ];
     pillow = [ ];
+    pillow-heif = [ pillow-heif ];
+    pydicom = [ pydicom ];
+    rawpy = [
+      numpy
+      rawpy
+    ];
     simpleitk = [ ];
     spe = [ ];
     swf = [ ];
     tifffile = [ tifffile ];
     pyav = [ av ];
-    heif = [ pillow-heif ];
   };
 
   nativeCheckInputs = [
-    fsspec
     gitMinimal
     psutil
     pytestCheckHook
     writableTmpDirAsHomeHook
   ]
-  ++ fsspec.optional-dependencies.github
-  ++ lib.concatAttrValues optional-dependencies;
+  # rawpy causes an infinite recursion
+  ++ lib.concatAttrValues (lib.removeAttrs optional-dependencies [ "rawpy" ]);
 
   pytestFlags = [ "--test-images=file://${test_images}" ];
 
