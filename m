From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pip-api: modernize
Date: Sat, 02 May 2026 09:22:30 +0000
Message-ID: <515798.patch.a4c24f0bfcce@nixpkgs.nixlore.dev>
In-Reply-To: <515798@nixpkgs.nixlore.dev>
References: <515798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515798/commits/a4c24f0bfcce628b663379074b78d8392696e81d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pip-api/default.nix           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pip-api/default.nix b/pkgs/development/python-modules/pip-api/default.nix
index c3653d0f5af4..f7c1e91808ec 100644
--- a/pkgs/development/python-modules/pip-api/default.nix
+++ b/pkgs/development/python-modules/pip-api/default.nix
@@ -9,7 +9,7 @@
   virtualenv,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pip-api";
   version = "0.0.34";
   pyproject = true;
@@ -17,13 +17,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "di";
     repo = "pip-api";
-    tag = version;
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nmCP4hp+BsD80OBjerOu+QTBBExGHvn/v19od4V3ncI=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ pip ];
+  dependencies = [ pip ];
 
   nativeCheckInputs = [
     pretend
@@ -44,9 +44,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Importable pip API";
-    homepage = "https://github.com/di/pip-api";
-    changelog = "https://github.com/di/pip-api/blob/${version}/CHANGELOG";
-    license = with lib.licenses; [ mit ];
+    homepage = "https://github.com/di/pip-api/";
+    changelog = "https://github.com/di/pip-api/blob/${finalAttrs.src.tag}/CHANGELOG";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
