From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psycopg: 3.2.12 -> 3.3.0
Date: Mon, 01 Dec 2025 15:40:08 +0000
Message-ID: <466859.patch.b4939cf3f544@nixpkgs.nixlore.dev>
In-Reply-To: <466859@nixpkgs.nixlore.dev>
References: <466859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466859/commits/b4939cf3f544ee9cbab3dbb1ec6a0fcbe1c306f4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/psycopg/psycopg/blob/3.3.0/docs/news.rst#current-release
---
 .../python-modules/psycopg/default.nix        | 43 ++++++++++++-------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index b6558b5ff693..970efebe3b61 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchurl,
+  pythonOlder,
   replaceVars,
 
   # build
@@ -34,13 +35,14 @@
 
 let
   pname = "psycopg";
-  version = "3.2.12";
+  version = "3.3.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "psycopg";
     repo = "psycopg";
     tag = version;
-    hash = "sha256-g1mms12EqRiln5dK/BmBa9dd9duSPRgRIiZkVmSRaYI=";
+    hash = "sha256-X4gpknLotZ1RmWaTdY6I7w+unSJMc56UI1Ddi7edGSg=";
   };
 
   patches = [
@@ -59,8 +61,7 @@ let
 
   psycopg-c = buildPythonPackage {
     pname = "${pname}-c";
-    inherit version src;
-    format = "pyproject";
+    inherit version pyproject src;
 
     # apply patches to base repo
     inherit patches;
@@ -68,15 +69,23 @@ let
     # move into source root after patching
     postPatch = ''
       cd psycopg_c
+
+      substituteInPlace pyproject.toml \
+        --replace-fail "setuptools ==" "setuptools >="
     '';
 
-    nativeBuildInputs = [
+    build-system = [
       cython
-      libpq.pg_config
       setuptools
+    ]
+    ++ lib.optional (pythonOlder "3.11") [
       tomli
     ];
 
+    nativeBuildInputs = [
+      libpq.pg_config
+    ];
+
     buildInputs = [
       libpq
     ];
@@ -91,8 +100,7 @@ let
 
   psycopg-pool = buildPythonPackage {
     pname = "${pname}-pool";
-    inherit version src;
-    format = "setuptools";
+    inherit version pyproject src;
 
     # apply patches to base repo
     inherit patches;
@@ -102,7 +110,9 @@ let
       cd psycopg_pool
     '';
 
-    propagatedBuildInputs = [ typing-extensions ];
+    build-system = [ setuptools ];
+
+    dependencies = [ typing-extensions ];
 
     # tested in psycopg
     doCheck = false;
@@ -114,8 +124,12 @@ let
 in
 
 buildPythonPackage rec {
-  inherit pname version src;
-  pyproject = true;
+  inherit
+    pname
+    version
+    pyproject
+    src
+    ;
 
   outputs = [
     "out"
@@ -139,12 +153,11 @@ buildPythonPackage rec {
     cd psycopg
   '';
 
-  nativeBuildInputs = [
-    setuptools
-  ]
+  build-system = [ setuptools ];
+
   # building the docs fails with the following error when cross compiling
   #  AttributeError: module 'psycopg_c.pq' has no attribute '__impl__'
-  ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [
+  nativeBuildInputs = lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [
     furo
     sphinx-autodoc-typehints
     sphinxHook
