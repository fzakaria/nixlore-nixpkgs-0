From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pycryptodomex: use mkPythonMetaPackage
Date: Wed, 25 Nov 2026 18:50:57 +0000
Message-ID: <593227.patch.c7f81847a018@nixpkgs.nixlore.dev>
In-Reply-To: <593227@nixpkgs.nixlore.dev>
References: <593227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593227/commits/c7f81847a018e8003920b4e483e062d1f0d64982
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a78de6869cac81a1e8be34897f66acf588e0da27)
---
 .../python-modules/pycryptodome/default.nix     | 11 ++++++++++-
 .../python-modules/pycryptodomex/default.nix    | 17 ++++++++---------
 2 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
index 2e2fe399325e..3d46401c0266 100644
--- a/pkgs/development/python-modules/pycryptodome/default.nix
+++ b/pkgs/development/python-modules/pycryptodome/default.nix
@@ -4,6 +4,7 @@
   callPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  python,
   setuptools,
 }:
 
@@ -21,6 +22,11 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  postInstall = ''
+    # also provide the namespace distributed by pycryptodomex
+    ln -s Crypto "$out/${python.sitePackages}/Cryptodome"
+  '';
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
@@ -29,7 +35,10 @@ buildPythonPackage (finalAttrs: {
     export PYTHONPATH="test_vectors:$PYTHONPATH"
   '';
 
-  pythonImportsCheck = [ "Crypto" ];
+  pythonImportsCheck = [
+    "Crypto"
+    "Cryptodome"
+  ];
 
   meta = {
     description = "Self-contained cryptographic library";
diff --git a/pkgs/development/python-modules/pycryptodomex/default.nix b/pkgs/development/python-modules/pycryptodomex/default.nix
index 56b09bdda832..04aaa369d4dc 100644
--- a/pkgs/development/python-modules/pycryptodomex/default.nix
+++ b/pkgs/development/python-modules/pycryptodomex/default.nix
@@ -1,11 +1,10 @@
-{ pycryptodome }:
+{
+  mkPythonMetaPackage,
+  pycryptodome,
+}:
 
-(pycryptodome.overrideAttrs (oldAttrs: {
+mkPythonMetaPackage {
   pname = "pycryptodomex";
-
-  postPatch = ''
-    touch .separate_namespace
-  '';
-
-  pythonImportsCheck = [ "Cryptodome" ];
-}))
+  inherit (pycryptodome) version;
+  dependencies = [ pycryptodome ];
+}
