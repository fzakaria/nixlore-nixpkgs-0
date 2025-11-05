From: "1\\13121)11_11\\/1" <n3rdium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pyfastnoisesimd: fix build
Date: Wed, 05 Nov 2025 16:03:58 +0000
Message-ID: <458858.patch.248c6a413ead@nixpkgs.nixlore.dev>
In-Reply-To: <458858@nixpkgs.nixlore.dev>
References: <458858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458858/commits/248c6a413eade313a6d30b68dad856325da5a284
X-GitHub-Login: N3RDIUM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 .../pyfastnoisesimd/default.nix               | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyfastnoisesimd/default.nix b/pkgs/development/python-modules/pyfastnoisesimd/default.nix
index fafbef4bc035..8a742873b4ce 100644
--- a/pkgs/development/python-modules/pyfastnoisesimd/default.nix
+++ b/pkgs/development/python-modules/pyfastnoisesimd/default.nix
@@ -1,7 +1,9 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, numpy
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  numpy,
 }:
 
 buildPythonPackage rec {
@@ -13,13 +15,16 @@ buildPythonPackage rec {
     sha256 = "sha256-S6KCepnp20w4LxVB5gOnUmtzbGJ1Xs982PSQr6XBAW0";
   };
 
-  format = "setuptools";
-  propagatedBuildInputs = [ numpy ];
+  pyproject = true;
+  
+  build-system = [ setuptools ];
 
-  meta = with lib; {
+  dependencies = [ numpy ];
+
+  meta = {
     description = "Python module wrapping C++ FastNoiseSIMD";
     homepage = "https://github.com/robbmcleod/pyfastnoisesimd";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ n3rdium ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ n3rdium ];
   };
 }
