From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upsies: 2025.04.21 -> 2025.09.20
Date: Sat, 27 Sep 2025 22:44:14 +0000
Message-ID: <446787.patch.801c7d255cb5@nixpkgs.nixlore.dev>
In-Reply-To: <446787@nixpkgs.nixlore.dev>
References: <446787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446787/commits/801c7d255cb52d58b1d2dc19783c92ae169a5391
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsies/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
index 4fb775877c90..e77e7798a8ac 100644
--- a/pkgs/by-name/up/upsies/package.nix
+++ b/pkgs/by-name/up/upsies/package.nix
@@ -17,7 +17,7 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "upsies";
-  version = "2025.04.21";
+  version = "2025.09.20";
   pyproject = true;
 
   src = fetchFromGitea {
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
     owner = "plotski";
     repo = "upsies";
     tag = "v${version}";
-    hash = "sha256-gjv0HOFV1VdfhVejGbV2+bMxP9BPfB3/3p6nOAYMS34=";
+    hash = "sha256-g6LS/kJ13IfmDxPJ6hnX4rSxr6TroPM+sIwQeqdHNVs=";
   };
 
   patches = [
@@ -37,9 +37,7 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
-  build-system = with python3Packages; [
-    setuptools
-  ];
+  build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
     aiobtclientapi
@@ -65,9 +63,10 @@ python3Packages.buildPythonApplication rec {
     with python3Packages;
     [
       pytest-asyncio
+      pytest-cov-stub
+      pytest-httpserver
       pytest-mock
       pytest-timeout
-      pytest-httpserver
       pytestCheckHook
       trustme
     ]
@@ -94,7 +93,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Toolkit for collecting, generating, normalizing and sharing video metadata";
     homepage = "https://upsies.readthedocs.io/";
-    license = with licenses; [ gpl3Plus ];
+    license = licenses.gpl3Plus;
     mainProgram = "upsies";
     maintainers = with maintainers; [ ambroisie ];
   };
