From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eth-utils: cleanup
Date: Mon, 25 May 2026 17:28:35 +0000
Message-ID: <524107.patch.ba36dcb747c3@nixpkgs.nixlore.dev>
In-Reply-To: <524107@nixpkgs.nixlore.dev>
References: <524107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524107/commits/ba36dcb747c337bea504f938916b9545adb2972a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eth-utils/default.nix      | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
index 21932a7e435a..4f18d11e32e8 100644
--- a/pkgs/development/python-modules/eth-utils/default.nix
+++ b/pkgs/development/python-modules/eth-utils/default.nix
@@ -2,21 +2,25 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
   isPyPy,
+
   # dependencies
   eth-hash,
   eth-typing,
   cytoolz,
   toolz,
   pydantic,
-  # nativeCheckInputs
+
+  # tests
   hypothesis,
   mypy,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "eth-utils";
   version = "6.0.0";
   pyproject = true;
@@ -24,7 +28,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-utils";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-U1RSKaLw/gDg4lMjkTwR/Wfb5wqQctML9CDZBILMBys=";
   };
 
@@ -35,7 +39,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     eth-hash
     eth-typing
   ]
@@ -52,7 +56,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "eth_utils" ];
 
-  disabledTests = [ "test_install_local_wheel" ];
+  disabledTests = [
+    # Exception: Expected one wheel. Instead found: [] in project /build/source
+    "test_install_local_wheel"
+  ];
 
   disabledTestPaths = [
     # Typing tests fail like:
@@ -61,10 +68,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/ethereum/eth-utils/blob/${src.rev}/docs/release_notes.rst";
+    changelog = "https://github.com/ethereum/eth-utils/blob/${finalAttrs.src.tag}/docs/release_notes.rst";
     description = "Common utility functions for codebases which interact with ethereum";
     homepage = "https://github.com/ethereum/eth-utils";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ siraben ];
   };
-}
+})
