From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plopp: 26.7.0 -> 26.9.0
Date: Thu, 24 Sep 2026 10:54:29 +0000
Message-ID: <566477.patch.7019a3248b87@nixpkgs.nixlore.dev>
In-Reply-To: <566477@nixpkgs.nixlore.dev>
References: <566477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566477/commits/7019a3248b873aa6c9826d64945efe56bfba2332
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scipp/plopp/compare/26.7.0...26.9.0
---
 .../python-modules/plopp/default.nix          | 20 ++-----------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/plopp/default.nix b/pkgs/development/python-modules/plopp/default.nix
index d6f95cefdfa7..4db5cd0be957 100644
--- a/pkgs/development/python-modules/plopp/default.nix
+++ b/pkgs/development/python-modules/plopp/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
-  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -37,24 +35,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plopp";
-  version = "26.7.0";
+  version = "26.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipp";
     repo = "plopp";
     tag = finalAttrs.version;
-    hash = "sha256-TpoTOzdD8N9IcATmMRTfbSSBWwosxCW+MBa5MDtabf8=";
+    hash = "sha256-yl3GhHKtz2QItKIDOfR8xAtzeoOVPC9Ve9xnbBv2d48=";
   };
 
-  patches = [
-    # Fixes test failures: https://github.com/scipp/plopp/pull/592
-    (fetchpatch {
-      url = "https://github.com/scipp/plopp/commit/4d2aac82d9ac42f5b74b4e12de689a627e1fc457.patch";
-      hash = "sha256-Kec+AQrwCNE8X/EfUzXMZIxD8puVbmrR3y6J7EThBlk=";
-    })
-  ];
-
   build-system = [
     setuptools
     setuptools-scm
@@ -83,12 +73,6 @@ buildPythonPackage (finalAttrs: {
     xarray
   ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.14") [
-    # https://github.com/scipp/plopp/issues/508
-    "test_move_cut"
-    "test_value_cuts"
-  ];
-
   env = {
     # See: https://github.com/scipp/plopp/blob/25.05.0/src/plopp/data/examples.py
     PLOPP_DATA_DIR =
