From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.helium: migrate to finalAttrs
Date: Wed, 13 May 2026 06:48:57 +0000
Message-ID: <519664.patch.bd7ccb197bb8@nixpkgs.nixlore.dev>
In-Reply-To: <519664@nixpkgs.nixlore.dev>
References: <519664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519664/commits/bd7ccb197bb8f4077bef1df4d48c51d76bddd3ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/helium/default.nix         | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/helium/default.nix b/pkgs/development/python-modules/helium/default.nix
index 3871dc20107e..224b96664346 100644
--- a/pkgs/development/python-modules/helium/default.nix
+++ b/pkgs/development/python-modules/helium/default.nix
@@ -13,7 +13,7 @@
   stdenv,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "helium";
   version = "7.0.1";
   pyproject = true;
@@ -21,17 +21,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mherrmann";
     repo = "helium";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-gIezXLVlPOpc5GY0eK7ua6TOiAlWV9/oGZQbimKnzjI=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [
-    selenium
-  ];
+  dependencies = [ selenium ];
 
   nativeCheckInputs = [
     firefox
@@ -59,15 +55,13 @@ buildPythonPackage rec {
     "tests/api/test_write.py"
   ];
 
-  pythonImportsCheck = [
-    "helium"
-  ];
+  pythonImportsCheck = [ "helium" ];
 
   meta = {
     description = "Lighter web automation with Python";
     homepage = "https://github.com/mherrmann/helium";
-    changelog = "https://github.com/mherrmann/helium/releases/tag/v${version}";
+    changelog = "https://github.com/mherrmann/helium/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     teams = with lib.teams; [ ngi ];
   };
-}
+})
