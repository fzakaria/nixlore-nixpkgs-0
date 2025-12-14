From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mkdocs-swagger-ui-tag: modernize
Date: Sun, 14 Dec 2025 14:47:57 +0000
Message-ID: <470751.patch.09f5cbf51da1@nixpkgs.nixlore.dev>
In-Reply-To: <470751@nixpkgs.nixlore.dev>
References: <470751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470751/commits/09f5cbf51da1ad3d7fcca046cc401d0c7f5f3854
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 861f86909d8d28c34445a4d3cc759e679c4bb237)
---
 .../mkdocs-swagger-ui-tag/default.nix         | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
index 9670e28562ce..e0452a742ad5 100644
--- a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
+++ b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
@@ -1,21 +1,25 @@
 {
-  beautifulsoup4,
+  lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
-  lib,
+
+  # dependencies
+  beautifulsoup4,
+
+  # tests
+  click,
   mkdocs,
   playwright,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "mkdocs-swagger-ui-tag";
   version = "0.7.2";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Blueswen";
@@ -24,13 +28,17 @@ buildPythonPackage rec {
     hash = "sha256-5bQJMmPrweIAR42bjfWHUqnSy4IFoTpFoBaV+Gj/OGI=";
   };
 
-  propagatedBuildInputs = [
-    beautifulsoup4
+  build-system = [
     hatchling
-    mkdocs
+  ];
+
+  dependencies = [
+    beautifulsoup4
   ];
 
   nativeCheckInputs = [
+    click
+    mkdocs
     playwright
     pytestCheckHook
   ];
