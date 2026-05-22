From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysocks: modernize and migrate to pyproject
Date: Fri, 22 May 2026 12:37:19 +0000
Message-ID: <523010.patch.8826b1e458e9@nixpkgs.nixlore.dev>
In-Reply-To: <523010@nixpkgs.nixlore.dev>
References: <523010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523010/commits/8826b1e458e9361bdd0fb4789cf9f0fe516950d7
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysocks/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pysocks/default.nix b/pkgs/development/python-modules/pysocks/default.nix
index 6c521221391c..100650decf61 100644
--- a/pkgs/development/python-modules/pysocks/default.nix
+++ b/pkgs/development/python-modules/pysocks/default.nix
@@ -2,24 +2,25 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pysocks";
   version = "1.7.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "PySocks";
-    inherit version;
+    inherit (finalAttrs) version;
     sha256 = "184sg65mbmih6ljblfsxcmq5js5l7dj3gpn618w9q5dy3rbh921z";
   };
 
-  doCheck = false;
+  build-system = [ setuptools ];
 
   meta = {
     description = "SOCKS module for Python";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ thoughtpolice ];
   };
-}
+})
