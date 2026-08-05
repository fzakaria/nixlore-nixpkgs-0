From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.emerge: 2.8.1 -> 2.8.2; set update script
Date: Wed, 05 Aug 2026 06:08:17 +0000
Message-ID: <549402.patch.99ca037525f3@nixpkgs.nixlore.dev>
In-Reply-To: <549402@nixpkgs.nixlore.dev>
References: <549402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549402/commits/99ca037525f375104c06ab0bd92e50bf525be3db
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version to 2.x because 3.x is still in development and may not be ready
for production.
---
 pkgs/development/python-modules/emerge/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
index 810182d8afbb..c95d29caaee0 100644
--- a/pkgs/development/python-modules/emerge/default.nix
+++ b/pkgs/development/python-modules/emerge/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
+  nix-update-script,
 
   cudaPackages,
 
@@ -37,6 +38,7 @@
   callPackage,
 
   cudaSupport ? config.cudaSupport,
+  withMkl ? stdenv.hostPlatform.isx86_64 && config.allowUnfree,
 }:
 
 let
@@ -61,7 +63,7 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "emerge";
-  version = "2.8.1";
+  version = "2.8.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -69,7 +71,7 @@ buildPythonPackage (finalAttrs: {
     owner = "FennisRobert";
     repo = "EMerge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TArhxtPAGEmPI4L+/pgy+RhV9atAZ5Ig0TkUDoV+eXQ=";
+    hash = "sha256-wxJeSiHfYTY7mRll8cxJSpdciun+uw5V7FLTUKuHu28=";
   };
 
   postPatch = ''
@@ -103,7 +105,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   buildInputs =
-    lib.optionals stdenv.hostPlatform.isx86_64 [
+    lib.optionals withMkl [
       mkl
     ]
     ++ lib.optionals cudaSupport [
@@ -145,11 +147,16 @@ buildPythonPackage (finalAttrs: {
       ;
 
     tests = callPackage ./tests { };
+
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=^v(2\\.[0-9].*)$" ];
+    };
   };
 
   meta = {
     description = "Electromagnetic field computation program";
     homepage = "https://github.com/FennisRobert/EMerge";
+    mainProgram = "emerge";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ eljamm ];
     teams = with lib.teams; [ ngi ];
