From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/91] python3Packages.python-join-api: 0.0.9 -> 0.1.1
Date: Wed, 03 Jun 2026 02:53:33 +0000
Message-ID: <527384.patch.322427c365e2@nixpkgs.nixlore.dev>
In-Reply-To: <527384@nixpkgs.nixlore.dev>
References: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384/commits/322427c365e206915ddc6a98cbf75349cf5306b8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nkgilley/python-join-api/releases/tag/0.1.1
---
 .../python-join-api/default.nix               | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-join-api/default.nix b/pkgs/development/python-modules/python-join-api/default.nix
index 7d40949ba733..b27ac6795a2f 100644
--- a/pkgs/development/python-modules/python-join-api/default.nix
+++ b/pkgs/development/python-modules/python-join-api/default.nix
@@ -1,20 +1,23 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   flask,
   requests,
+  yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-join-api";
-  version = "0.0.9";
+  version = "0.1.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-FGqOqOd9VVH9hxMqYH7M10W+g5tpImxs+K4AHJJZRaE=";
+  src = fetchFromGitHub {
+    owner = "nkgilley";
+    repo = "python-join-api";
+    tag = finalAttrs.version;
+    hash = "sha256-sT/IS7UshXSVaonegvcn4u2a8CNCRiiovcQ8uAyfU1Q=";
   };
 
   build-system = [ setuptools ];
@@ -22,6 +25,7 @@ buildPythonPackage rec {
   dependencies = [
     flask
     requests
+    yarl
   ];
 
   pythonImportsCheck = [ "pyjoin" ];
@@ -30,9 +34,10 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
+    changelog = "https://github.com/nkgilley/python-join-api/releases/tag/${finalAttrs.src.tag}";
     description = "Python API for interacting with Join by joaoapps";
     homepage = "https://github.com/nkgilley/python-join-api";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
-}
+})
