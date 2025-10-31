From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pydicom: add missing pydicom[pixeldata] optdepends
Date: Fri, 31 Oct 2025 03:33:33 +0000
Message-ID: <457143.patch.569dba35bb41@nixpkgs.nixlore.dev>
In-Reply-To: <457143@nixpkgs.nixlore.dev>
References: <457143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457143/commits/569dba35bb415fdd7ab3045ba9621f14e01c0589
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also moved tests to passthru to break dependency cycle
---
 .../python-modules/pydicom/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
index fe473e4f0c57..0a8ca2dcf87c 100644
--- a/pkgs/development/python-modules/pydicom/default.nix
+++ b/pkgs/development/python-modules/pydicom/default.nix
@@ -10,7 +10,9 @@
   # optional/test dependencies
   gdcm,
   pillow,
+  pydicom,
   pyjpegls,
+  pylibjpeg,
   pylibjpeg-libjpeg,
   writableTmpDirAsHomeHook,
 }:
@@ -46,11 +48,12 @@ buildPythonPackage rec {
     pixeldata = [
       pillow
       pyjpegls
-      #pylibjpeg.optional-dependencies.openjpeg # infinite recursion
-      #pylibjpeg.optional-dependencies.rle # infinite recursion
+      pylibjpeg
       pylibjpeg-libjpeg
       gdcm
-    ];
+    ]
+    ++ pylibjpeg.optional-dependencies.openjpeg
+    ++ pylibjpeg.optional-dependencies.rle;
   };
 
   nativeCheckInputs = [
@@ -61,6 +64,12 @@ buildPythonPackage rec {
 
   passthru.pydicom-data = test_data;
 
+  doCheck = false; # circular dependency
+
+  passthru.tests.pytest = pydicom.overridePythonAttrs {
+    doCheck = true;
+  };
+
   # Setting $HOME to prevent pytest to try to create a folder inside
   # /homeless-shelter which is read-only.
   # Linking pydicom-data dicom files to $HOME/.pydicom/data
