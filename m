From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.guidata: 3.14.2 -> 3.17.3
Date: Wed, 11 Nov 2026 17:48:51 +0000
Message-ID: <586824.patch.3c4f75569371@nixpkgs.nixlore.dev>
In-Reply-To: <586824@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824/commits/3c4f75569371108ac9b019f6213c4a91ec4e32c8
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/guidata/default.nix           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
index 43f32dece3e1..65d87fbf147b 100644
--- a/pkgs/development/python-modules/guidata/default.nix
+++ b/pkgs/development/python-modules/guidata/default.nix
@@ -8,12 +8,10 @@
   setuptools,
 
   # dependencies
-  distutils,
   h5py,
   numpy,
   qtpy,
   requests,
-  tomli,
 
   # tests
   pytestCheckHook,
@@ -30,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "guidata";
-  version = "3.14.2";
+  version = "3.17.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PlotPyStack";
     repo = "guidata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iUfZX51Ef1PY7roy9ER8hG34BAhCLs3Sagoasd5BT3E=";
+    hash = "sha256-hvP+FFTgoN3NIPvHD2EMC+2kRSJqulgE8LZMzjDlSm4=";
   };
 
   build-system = [
@@ -45,12 +43,10 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    distutils
     h5py
     numpy
     qtpy
     requests
-    tomli
   ];
 
   nativeCheckInputs = [
@@ -61,11 +57,15 @@ buildPythonPackage (finalAttrs: {
   ];
 
   preCheck = ''
-    export QT_PLUGIN_PATH="${lib.getBin qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}"
+    export QT_PLUGIN_PATH="${lib.getBin qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}:${qt6.qtsvg}/${qt6.qtbase.qtPluginPrefix}"
     export QT_QPA_PLATFORM=offscreen
   '';
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = [
+    # fails by a 1px margin due to font size issues, safe to ignore
+    "test_histogram_range_widget_fields_fit_their_values"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Fatal Python error: Segmentation fault
     # guidata/dataset/qtitemwidgets.py", line 633 in __init__
     "test_all_items"
