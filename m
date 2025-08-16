From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.highdicom: add missing pyjpegls dependency
Date: Sat, 16 Aug 2025 15:28:44 +0000
Message-ID: <434259.patch.71e560379007@nixpkgs.nixlore.dev>
In-Reply-To: <434259@nixpkgs.nixlore.dev>
References: <434259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434259/commits/71e560379007d211451006e1fe6ce02c6be0c077
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/highdicom/default.nix      | 22 ++-----------------
 1 file changed, 2 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index abfb7f2badd5..444ebc7b1cbb 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -7,6 +7,7 @@
   numpy,
   pillow,
   pydicom,
+  pyjpegls,
   pylibjpeg,
   pylibjpeg-libjpeg,
   pylibjpeg-openjpeg,
@@ -44,6 +45,7 @@ buildPythonPackage rec {
     numpy
     pillow
     pydicom
+    pyjpegls
     typing-extensions
   ];
 
@@ -55,10 +57,6 @@ buildPythonPackage rec {
     ];
   };
 
-  pythonRemoveDeps = [
-    "pyjpegls" # not directly used
-  ];
-
   nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.libjpeg;
   preCheck = ''
     export HOME=$TMP/test-home
@@ -66,22 +64,6 @@ buildPythonPackage rec {
     ln -s ${test_data}/data_store/data $HOME/.pydicom/data
   '';
 
-  disabledTests = [
-    # require pyjpegls
-    "test_construction_10"
-    "test_jpegls_monochrome"
-    "test_jpegls_rgb"
-    "test_jpeglsnearlossless_monochrome"
-    "test_jpeglsnearlossless_rgb"
-    "test_multi_frame_sm_image_ushort_encapsulated_jpegls"
-    "test_monochrome_jpegls"
-    "test_monochrome_jpegls_near_lossless"
-    "test_rgb_jpegls"
-    "test_construction_autotile"
-    "test_pixel_types_fractional"
-    "test_pixel_types_labelmap"
-  ];
-
   pythonImportsCheck = [
     "highdicom"
     "highdicom.legacy"
