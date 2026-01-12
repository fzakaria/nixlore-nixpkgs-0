From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: separate pname and version
Date: Mon, 12 Jan 2026 19:48:27 +0000
Message-ID: <479434.c3740227694@nixpkgs.nixlore.dev>
In-Reply-To: <479434@nixpkgs.nixlore.dev>
References: <479434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479434#issuecomment-3740227694
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a patch:
```patch
diff --git a/pkgs/by-name/ja/jasp-desktop/modules.nix b/pkgs/by-name/ja/jasp-desktop/modules.nix
index b6201ce2e829..c104577ea9a6 100644
--- a/pkgs/by-name/ja/jasp-desktop/modules.nix
+++ b/pkgs/by-name/ja/jasp-desktop/modules.nix
@@ -7,9 +7,7 @@
 
 with rPackages;
 let
-  buildRPackage' = args: buildRPackage ({ name = "${args.pname}-${args.version}"; } // args);
-
-  jaspGraphs = buildRPackage' {
+  jaspGraphs = buildRPackage {
     pname = "jaspGraphs";
     version = "0.19.2-unstable-2025-07-25";
 
@@ -41,7 +39,7 @@ let
     hash = "sha256-VOMcoXpLH24auQfZCWW6hQ10u6n2GxuEQHMaXrvGTnI=";
   };
 
-  jaspBase = buildRPackage' {
+  jaspBase = buildRPackage {
     pname = "jaspBase";
     version = jasp-version;
 
@@ -82,7 +80,7 @@ let
     ];
   };
 
-  stanova = buildRPackage' {
+  stanova = buildRPackage {
     pname = "stanova";
     version = "0.3-unstable-2021-06-06";
 
@@ -102,7 +100,7 @@ let
     ];
   };
 
-  bstats = buildRPackage' {
+  bstats = buildRPackage {
     pname = "bstats";
     version = "0.0.0.9004-unstable-2023-09-08";
 
@@ -120,7 +118,7 @@ let
     ];
   };
 
-  flexplot = buildRPackage' {
+  flexplot = buildRPackage {
     pname = "flexplot";
     version = "0.25.5";
 
@@ -153,7 +151,7 @@ let
   };
 
   # conting has been removed from CRAN
-  conting' = buildRPackage' {
+  conting' = buildRPackage {
     pname = "conting";
     version = "1.7.9999";
 
@@ -180,7 +178,7 @@ let
       hash,
       deps,
     }:
-    buildRPackage' {
+    buildRPackage {
       inherit pname version;
       src = fetchFromGitHub {
         name = "${pname}-${version}-source";
diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index af4a04233e0e..df463e2f564b 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -10,8 +10,6 @@
 }:
 
 {
-  pname,
-  version,
   buildInputs ? [ ],
   requireX ? false,
   ...
@@ -19,7 +17,6 @@
 
 stdenv.mkDerivation (
   {
-    inherit pname version;
     buildInputs =
       buildInputs
       ++ [
@@ -80,6 +77,6 @@ stdenv.mkDerivation (
   }
   // attrs
   // {
-    name = "r-${pname}-${version}";
+    name = "r-${attrs.name or "${attrs.pname}-${attrs.version}"}";
   }
 )
```
