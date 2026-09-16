From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.shacl2code: cleanup
Date: Wed, 16 Sep 2026 15:08:53 +0000
Message-ID: <563941.patch.acc58f9ef7de@nixpkgs.nixlore.dev>
In-Reply-To: <563941@nixpkgs.nixlore.dev>
References: <563941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563941/commits/acc58f9ef7de91403371898176b37bbd20d2b914
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shacl2code/default.nix        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/shacl2code/default.nix b/pkgs/development/python-modules/shacl2code/default.nix
index fcf68d7533ba..c6457fe187e3 100644
--- a/pkgs/development/python-modules/shacl2code/default.nix
+++ b/pkgs/development/python-modules/shacl2code/default.nix
@@ -2,10 +2,16 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
+
+  # dependencies
   jinja2,
   jsonschema,
-  nix-update-script,
+
+  # tests
+  addBinToPathHook,
   pyrefly,
   pyright,
   pyshacl,
@@ -20,7 +26,6 @@ buildPythonPackage (finalAttrs: {
   pname = "shacl2code";
   version = "1.3.2";
   pyproject = true;
-
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -38,6 +43,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     jsonschema
     pyrefly
     pyright
@@ -48,10 +54,6 @@ buildPythonPackage (finalAttrs: {
     types-jsonschema
   ];
 
-  preCheck = ''
-    export PATH="$out/bin:$PATH"
-  '';
-
   pythonImportsCheck = [ "shacl2code" ];
 
   disabledTestPaths = [
@@ -65,8 +67,6 @@ buildPythonPackage (finalAttrs: {
     "tests/test_rust.py"
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Convert SHACL model to code bindings";
     homepage = "https://github.com/JPEWdev/shacl2code";
