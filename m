From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.invoke: 2.2.1 -> 3.0.3
Date: Tue, 18 Aug 2026 19:12:04 +0000
Message-ID: <554025.patch.c1aaa60ea5f4@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/c1aaa60ea5f49acc2fcec79d2a04eb19b47b9f67
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.pyinvoke.org/changelog.html
---
 pkgs/development/python-modules/invoke/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/invoke/default.nix b/pkgs/development/python-modules/invoke/default.nix
index 77f77a7e47ad..21032a269713 100644
--- a/pkgs/development/python-modules/invoke/default.nix
+++ b/pkgs/development/python-modules/invoke/default.nix
@@ -1,25 +1,28 @@
 {
   lib,
+  stdenv,
   bash,
   buildPythonPackage,
   fetchPypi,
-  stdenv,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "invoke";
-  version = "2.2.1";
-  format = "setuptools";
+  version = "3.0.3";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-UVv0m0pIkyt5sCRZA0jaIvOcSULf+ZGtH7i4uuob5wc=";
+    hash = "sha256-Q3tqYiIjgkOAv7TmT2EnEaa2SMeV9WXvyGJa9m+1fww=";
   };
 
   postPatch = ''
     sed -e 's|/bin/bash|${bash}/bin/bash|g' -i invoke/config.py
   '';
 
+  build-system = [ setuptools ];
+
   # errors with vendored libs
   doCheck = false;
 
@@ -33,8 +36,8 @@ buildPythonPackage rec {
   '';
 
   meta = {
-    changelog = "https://www.pyinvoke.org/changelog.html";
     description = "Pythonic task execution";
+    changelog = "https://www.pyinvoke.org/changelog.html";
     homepage = "https://www.pyinvoke.org/";
     license = lib.licenses.bsd2;
     maintainers = [ ];
