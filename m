From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.materialyoucolor: 2.0.10 -> 3.0.2
Date: Sun, 01 Mar 2026 10:16:20 +0000
Message-ID: <495481.patch.0380720cacbb@nixpkgs.nixlore.dev>
In-Reply-To: <495481@nixpkgs.nixlore.dev>
References: <495481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495481/commits/0380720cacbb1210d308aeadf39516a532a26e73
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../materialyoucolor/default.nix              | 42 ++++++++++---------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/materialyoucolor/default.nix b/pkgs/development/python-modules/materialyoucolor/default.nix
index 77ce6e11ab5c..db79728d6312 100644
--- a/pkgs/development/python-modules/materialyoucolor/default.nix
+++ b/pkgs/development/python-modules/materialyoucolor/default.nix
@@ -1,31 +1,27 @@
 {
   lib,
   buildPythonPackage,
-  fetchurl,
-  fetchPypi,
+  fetchFromGitHub,
+
   setuptools,
   pybind11,
-  requests,
-  rich,
+
   pillow,
+
+  psutil,
+  rich,
 }:
 
-let
-  test-image = fetchurl {
-    name = "test-image.jpg";
-    url = "https://unsplash.com/photos/u9tAl8WR3DI/download";
-    hash = "sha256-shGNdgOOydgGBtl/JCbTJ0AYgl+2xWvCgHBL+bEoTaE=";
-  };
-in
 buildPythonPackage (finalAttrs: {
   pname = "materialyoucolor";
-  version = "2.0.10";
+  version = "3.0.2";
   pyproject = true;
 
-  # PyPI sources contain additional vendored sources
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-MbTUB7mk/UtUswVZsNAxP21tofnRm3VUbtZdpSZx6nY=";
+  src = fetchFromGitHub {
+    owner = "T-Dynamos";
+    repo = "materialyoucolor-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CCpYrNp79gdnj5TYcQ7fEiLsFW/kbuZ+3/cHZF4Bv/s=";
   };
 
   build-system = [
@@ -33,15 +29,23 @@ buildPythonPackage (finalAttrs: {
     pybind11
   ];
 
+  dependencies = [
+    pillow
+  ];
+
   nativeCheckInputs = [
-    requests
+    psutil
     rich
-    pillow
   ];
 
   checkPhase = ''
     runHook preCheck
-    python tests/test_all.py ${test-image} 1
+
+    # test script taken from .github/workflows/cibuildwheel.yml
+    python -c "from PIL import Image; Image.new('RGB', (128, 128), (70, 120, 180)).save('test_image.jpg')"
+    python tests/test_all.py --image test_image.jpg --quality 1 --method pillow --tonal-spot
+    python tests/test_all.py --image test_image.jpg --quality 1 --method cpp --tonal-spot
+
     runHook postCheck
   '';
 
