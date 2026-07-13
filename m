From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.invoke: 2.2.1 -> 3.0.3
Date: Mon, 13 Jul 2026 09:36:55 +0000
Message-ID: <541370.patch.cad7f57ac36c@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/cad7f57ac36c7275efb2fd27af7ced7fca7a1840
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.pyinvoke.org/changelog.html#3.0.3
---
 pkgs/development/python-modules/invoke/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/invoke/default.nix b/pkgs/development/python-modules/invoke/default.nix
index 77f77a7e47ad..78e5f7156356 100644
--- a/pkgs/development/python-modules/invoke/default.nix
+++ b/pkgs/development/python-modules/invoke/default.nix
@@ -3,23 +3,28 @@
   bash,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   stdenv,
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
 
+  build-system = [
+    setuptools
+  ];
+
   # errors with vendored libs
   doCheck = false;
 
