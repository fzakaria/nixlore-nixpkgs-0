From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.heudiconv: 1.5.1 -> 1.6.0
Date: Sat, 21 Nov 2026 22:37:42 +0000
Message-ID: <591506.patch.9c3e511d3ced@nixpkgs.nixlore.dev>
In-Reply-To: <591506@nixpkgs.nixlore.dev>
References: <591506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591506/commits/9c3e511d3ced74a2e0f64f891b22a78ce5ce6a9e
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/heudiconv/default.nix           | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/heudiconv/default.nix b/pkgs/development/python-modules/heudiconv/default.nix
index fcb5d177f69f..46a676cda175 100644
--- a/pkgs/development/python-modules/heudiconv/default.nix
+++ b/pkgs/development/python-modules/heudiconv/default.nix
@@ -18,14 +18,14 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "heudiconv";
-  version = "1.5.1";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-EO3iKhFs7U/ekueeUK8PRif6NFcV6xoDIMC+9js0Q8o=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-ZLhlw11bOSEpZf17WXckn8/9nzAEkuRjNhGLYLIks6k=";
   };
 
   postPatch = ''
@@ -61,6 +61,8 @@ buildPythonPackage rec {
   disabledTests = [
     # No such file or directory
     "test_bvals_are_zero"
+    "test_convert_multiorient"
+    "test_convert_multiorient_nonunique"
 
     # tries to access internet
     "test_partial_xa_conversion"
@@ -69,8 +71,8 @@ buildPythonPackage rec {
   meta = {
     description = "Flexible DICOM converter for organizing imaging data";
     homepage = "https://heudiconv.readthedocs.io";
-    changelog = "https://github.com/nipy/heudiconv/releases/tag/v${version}";
+    changelog = "https://github.com/nipy/heudiconv/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
