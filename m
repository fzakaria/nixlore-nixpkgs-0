From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pycryptodome: run tests
Date: Wed, 25 Nov 2026 18:50:56 +0000
Message-ID: <593227.patch.67c74fd00b3b@nixpkgs.nixlore.dev>
In-Reply-To: <593227@nixpkgs.nixlore.dev>
References: <593227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593227/commits/67c74fd00b3b3e9d802651e45ed55cbc19fe22eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9478c8b0e943044b5970d9bbb27e0ec0873459c)
---
 .../python-modules/pycryptodome/default.nix   | 12 ++++---
 .../python-modules/pycryptodome/vectors.nix   | 35 -------------------
 2 files changed, 8 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pycryptodome/vectors.nix

diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
index d84ef5377b03..2e2fe399325e 100644
--- a/pkgs/development/python-modules/pycryptodome/default.nix
+++ b/pkgs/development/python-modules/pycryptodome/default.nix
@@ -3,12 +3,10 @@
   buildPythonPackage,
   callPackage,
   fetchFromGitHub,
+  pytestCheckHook,
   setuptools,
 }:
 
-let
-  test-vectors = callPackage ./vectors.nix { };
-in
 buildPythonPackage (finalAttrs: {
   pname = "pycryptodome";
   version = "4.6.0";
@@ -23,7 +21,13 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ test-vectors ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export PYTHONPATH="test_vectors:$PYTHONPATH"
+  '';
 
   pythonImportsCheck = [ "Crypto" ];
 
diff --git a/pkgs/development/python-modules/pycryptodome/vectors.nix b/pkgs/development/python-modules/pycryptodome/vectors.nix
deleted file mode 100644
index 745c83cca08c..000000000000
--- a/pkgs/development/python-modules/pycryptodome/vectors.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pycryptodome-test-vectors";
-  version = "1.0.14";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-1De0SjXcr8BibDVhv7G1BqG3x0RcxfudNuI3QWG8mjc=";
-    extension = "zip";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "pycryptodome_test_vectors" ];
-
-  meta = {
-    description = "Test vectors for PyCryptodome cryptographic library";
-    homepage = "https://www.pycryptodome.org/";
-    license = with lib.licenses; [
-      bsd2 # and
-      asl20
-    ];
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
