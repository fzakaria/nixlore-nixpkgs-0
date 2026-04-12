From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.emv: refactored code
Date: Sun, 12 Apr 2026 14:10:05 +0000
Message-ID: <509273.patch.003406ee9c8e@nixpkgs.nixlore.dev>
In-Reply-To: <509273@nixpkgs.nixlore.dev>
References: <509273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509273/commits/003406ee9c8ef4857244ac064ecc557a42b49093
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switched to Codeberg
switched to finalAttrs
switched to pythonRelaxDeps and pythonRemoveDeps
---
 .../python-modules/emv/default.nix            | 34 ++++++++++---------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/emv/default.nix b/pkgs/development/python-modules/emv/default.nix
index 6b2976b9743e..f41254933402 100644
--- a/pkgs/development/python-modules/emv/default.nix
+++ b/pkgs/development/python-modules/emv/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   click,
   pyscard,
   pycountry,
@@ -10,27 +10,29 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "emv";
   version = "1.0.14";
   pyproject = true;
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "russss";
     repo = "python-emv";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-MnaeQZ0rA3i0CoUA6HgJQpwk5yo4rm9e+pc5XzRd1eg=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '"enum-compat==0.0.3",' "" \
-      --replace-fail '"argparse==1.4.0",' "" \
-      --replace-fail "click==7.1.2" "click" \
-      --replace-fail "pyscard==2.0.0" "pyscard" \
-      --replace-fail "pycountry==20.7.3" "pycountry" \
-      --replace-fail "terminaltables==3.1.0" "terminaltables"
-  '';
+  pythonRelaxDeps = [
+    "click"
+    "pyscard"
+    "pycountry"
+    "terminaltables"
+  ];
+
+  pythonRemoveDeps = [
+    "enum-compat"
+    "argparse"
+  ];
 
   build-system = [ setuptools ];
 
@@ -47,10 +49,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Implementation of the EMV chip-and-pin smartcard protocol";
-    homepage = "https://github.com/russss/python-emv";
-    changelog = "https://github.com/russss/python-emv/releases/tag/v${version}";
+    homepage = "https://codeberg.org/russss/python-emv/";
+    changelog = "https://codeberg.org/russss/python-emv/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lukegb ];
     mainProgram = "emvtool";
   };
-}
+})
