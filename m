From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.retina-face: cleanup
Date: Thu, 13 Aug 2026 09:44:45 +0000
Message-ID: <552227.patch.aa8c93d99bd1@nixpkgs.nixlore.dev>
In-Reply-To: <552227@nixpkgs.nixlore.dev>
References: <552227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552227/commits/aa8c93d99bd16317573b4c14f8bafc1fd9c53dd5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/retina-face/default.nix    | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/retina-face/default.nix b/pkgs/development/python-modules/retina-face/default.nix
index 68aa6f19c7f9..005ab1ee7864 100644
--- a/pkgs/development/python-modules/retina-face/default.nix
+++ b/pkgs/development/python-modules/retina-face/default.nix
@@ -19,25 +19,19 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "retina-face";
   version = "0.0.17";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "serengil";
     repo = "retinaface";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-0s1CSGlK2bF1F2V/IuG2ZqD7CkNfHGvp1M5C3zDnuKs=";
   };
 
-  # requires internet connection
-  disabledTestPaths = [
-    "tests/test_actions.py"
-    "tests/test_align_first.py"
-    "tests/test_expand_face_area.py"
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -52,13 +46,20 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # requires internet connection
+  disabledTestPaths = [
+    "tests/test_actions.py"
+    "tests/test_align_first.py"
+    "tests/test_expand_face_area.py"
+  ];
+
   pythonImportsCheck = [ "retinaface" ];
 
   meta = {
     description = "Deep Face Detection Library for Python";
     homepage = "https://github.com/serengil/retinaface";
-    changelog = "https://github.com/serengil/retinaface/releases/tag/v${version}";
+    changelog = "https://github.com/serengil/retinaface/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ derdennisop ];
   };
-}
+})
