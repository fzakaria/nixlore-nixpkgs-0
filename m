From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.treelog: migrate to pyproject
Date: Sat, 06 Jun 2026 12:43:07 +0000
Message-ID: <528784.patch.d6a5a17f9e3f@nixpkgs.nixlore.dev>
In-Reply-To: <528784@nixpkgs.nixlore.dev>
References: <528784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528784/commits/d6a5a17f9e3fb715d619f6f2cbb4e4bcfd5a5bb3
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/treelog/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/treelog/default.nix b/pkgs/development/python-modules/treelog/default.nix
index af8bac1bf04e..f4d6ffbd9901 100644
--- a/pkgs/development/python-modules/treelog/default.nix
+++ b/pkgs/development/python-modules/treelog/default.nix
@@ -2,22 +2,25 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "treelog";
   version = "1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     sha256 = "0hnivz4p4llky6djxgcsr9r3j4vr46mkjvp0ksybhpx0fsnhdi81";
   };
 
-  pythonImportsCheck = [ "treelog" ];
+  build-system = [ setuptools ];
+
+  dependencies = [ typing-extensions ];
 
-  propagatedBuildInputs = [ typing-extensions ];
+  pythonImportsCheck = [ "treelog" ];
 
   meta = {
     description = "Logging framework that organizes messages in a tree structure";
