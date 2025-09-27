From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.py-cid: 0.3.0 -> 0.3.1
Date: Sat, 27 Sep 2025 20:38:01 +0000
Message-ID: <446766.patch.c8c4e0a0e9bc@nixpkgs.nixlore.dev>
In-Reply-To: <446766@nixpkgs.nixlore.dev>
References: <446766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446766/commits/c8c4e0a0e9bc91903026ebd44b07493d6c4abeac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ipld/py-cid/blob/v0.3.1/HISTORY.rst
---
 .../python-modules/py-cid/default.nix         | 42 +++++++++----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/py-cid/default.nix b/pkgs/development/python-modules/py-cid/default.nix
index 19966c227f02..7217ac0c0e75 100644
--- a/pkgs/development/python-modules/py-cid/default.nix
+++ b/pkgs/development/python-modules/py-cid/default.nix
@@ -1,48 +1,47 @@
 {
   lib,
+  base58,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
-  pytestCheckHook,
-  base58,
+  hypothesis,
+  morphys,
   py-multibase,
   py-multicodec,
-  morphys,
-  py-multihash,
-  hypothesis,
+  pymultihash,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "py-cid";
-  version = "0.3.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.5";
+  version = "0.3.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ipld";
     repo = "py-cid";
-    rev = "v${version}";
-    hash = "sha256-aN7ee25ghKKa90+FoMDCdGauToePc5AzDLV3tONvh4U=";
+    tag = "v${version}";
+    hash = "sha256-HvZqITvaYYnswSXb2I5xfp77ndZAwQQxGNsf/BgR+Sk=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "base58>=1.0.2,<2.0" "base58>=1.0.2" \
-      --replace "py-multihash>=0.2.0,<1.0.0" "py-multihash>=0.2.0" \
-      --replace "'pytest-runner'," ""
-  '';
+  pythonRelaxDeps = [ "base58" ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     base58
+    morphys
     py-multibase
     py-multicodec
-    morphys
-    py-multihash
+    pymultihash
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     hypothesis
+    pytest-cov-stub
+    pytestCheckHook
   ];
 
   pythonImportsCheck = [ "cid" ];
@@ -50,6 +49,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Self-describing content-addressed identifiers for distributed systems implementation in Python";
     homepage = "https://github.com/ipld/py-cid";
+    changelog = "https://github.com/ipld/py-cid/blob/${src.tag}/HISTORY.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ Luflosi ];
   };
