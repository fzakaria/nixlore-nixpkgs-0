From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.nclib: refactor
Date: Thu, 14 Aug 2025 05:21:08 +0000
Message-ID: <433560.patch.d7f5793ecaef@nixpkgs.nixlore.dev>
In-Reply-To: <433560@nixpkgs.nixlore.dev>
References: <433560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433560/commits/d7f5793ecaef8d7041da4b50ef251891593f1e1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nclib/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nclib/default.nix b/pkgs/development/python-modules/nclib/default.nix
index ccb70be52e6e..8e32235f733b 100644
--- a/pkgs/development/python-modules/nclib/default.nix
+++ b/pkgs/development/python-modules/nclib/default.nix
@@ -2,21 +2,21 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "nclib";
   version = "1.0.7";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-40Bdkhmd3LiZAR1v36puV9l4tgtDb6T8k9j02JTR4Jo=";
   };
 
+  build-system = [ setuptools ];
+
   # Project has no tests
   doCheck = false;
 
@@ -24,9 +24,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python module that provides netcat features";
-    mainProgram = "serve-stdio";
     homepage = "https://nclib.readthedocs.io/";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "serve-stdio";
   };
 }
