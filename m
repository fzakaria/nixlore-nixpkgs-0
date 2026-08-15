From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.guessit: 3.8.0 -> 4.4.0
Date: Sat, 15 Aug 2026 04:07:35 +0000
Message-ID: <552880.patch.03d0e6ced1ae@nixpkgs.nixlore.dev>
In-Reply-To: <552880@nixpkgs.nixlore.dev>
References: <552880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552880/commits/03d0e6ced1aeb85c86f37672985878ff3d4c0fbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/guessit-io/guessit/raw/v4.4.0/CHANGELOG.md
---
 .../python-modules/guessit/default.nix        | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/guessit/default.nix b/pkgs/development/python-modules/guessit/default.nix
index 0d5f90b96c94..d57a95009c9a 100644
--- a/pkgs/development/python-modules/guessit/default.nix
+++ b/pkgs/development/python-modules/guessit/default.nix
@@ -1,21 +1,21 @@
 {
   lib,
+  babelfish,
   buildPythonPackage,
   fetchPypi,
-  setuptools,
-  python-dateutil,
-  babelfish,
-  rebulk,
+  hatchling,
   py,
-  pytestCheckHook,
-  pytest-mock,
   pytest-benchmark,
+  pytest-mock,
+  pytestCheckHook,
+  python-dateutil,
   pyyaml,
+  rebulk,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "guessit";
-  version = "3.8.0";
+  version = "4.4.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -23,10 +23,10 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "guessit";
     inherit (finalAttrs) version;
-    hash = "sha256-Zhn8u/mgUQ7IwsM3RMQlHK0FB7HVc9Bch13hftxe2+0=";
+    hash = "sha256-zKLBns2HLHXufry9wRB19a6ISILsCtZ/dCw9JfLUe+s=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     rebulk
@@ -48,10 +48,10 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python library that extracts as much information as possible from a video filename";
-    mainProgram = "guessit";
     homepage = "https://guessit-io.github.io/guessit/";
     changelog = "https://github.com/guessit-io/guessit/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.lgpl3Only;
     maintainers = [ ];
+    mainProgram = "guessit";
   };
 })
