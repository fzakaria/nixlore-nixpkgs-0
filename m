From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python313Packages.cmudict: modernize
Date: Mon, 05 Jan 2026 05:39:09 +0000
Message-ID: <477045.patch.9d729253cfac@nixpkgs.nixlore.dev>
In-Reply-To: <477045@nixpkgs.nixlore.dev>
References: <477045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477045/commits/9d729253cfac7754d04e8314720e047d1f501885
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmudict/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cmudict/default.nix b/pkgs/development/python-modules/cmudict/default.nix
index c43bb3089540..52c11ee115e2 100644
--- a/pkgs/development/python-modules/cmudict/default.nix
+++ b/pkgs/development/python-modules/cmudict/default.nix
@@ -2,9 +2,9 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  poetry-core,
   importlib-metadata,
   importlib-resources,
+  poetry-core,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-9sHLmi/+zvOHvxobk75sYckbxvQXFPGDw+tNWz4f9fY=";
   };
 
@@ -27,9 +27,9 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "cmudict" ];
 
   meta = {
+    description = "Python wrapper package for The CMU Pronouncing Dictionary data files";
+    homepage = "https://github.com/prosegrinder/python-cmudict";
     changelog = "https://github.com/prosegrinder/python-cmudict/blob/v${finalAttrs.version}/CHANGELOG.md";
-    description = "A versioned python wrapper package for The CMU Pronouncing Dictionary data files";
-    homepage = "https://pypi.org/project/cmudict/";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ sandarukasa ];
   };
