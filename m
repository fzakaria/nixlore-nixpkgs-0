From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harlequin: 2.12.2 -> 2.13.0
Date: Wed, 02 Sep 2026 21:18:36 +0000
Message-ID: <559291.patch.610a93b2d55a@nixpkgs.nixlore.dev>
In-Reply-To: <559291@nixpkgs.nixlore.dev>
References: <559291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559291/commits/610a93b2d55a19f1e7c4997afdbe4f8b80bf7bac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/harlequin/compare/v2.12.2...v2.13.0

Changelog: https://github.com/tconbeer/harlequin/releases/tag/v2.13.0
---
 pkgs/by-name/ha/harlequin/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 59dc55a28a99..2f8e3ef95d11 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
-  version = "2.12.2";
+  version = "2.13.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,9 +21,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tconbeer";
     repo = "harlequin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IJeJMIB1+8/1p+ZhUf/EHm+zwsB8n5YRIHfd+a/WjQk=";
+    hash = "sha256-l8iLRLHf5m5ULClRtR+x0IJ3s/8NY5hVWFCODYhCcEo=";
   };
 
+  postPatch =
+    # The fake `ssh` client used by the ssh tests has a `/usr/bin/env` shebang
+    ''
+      patchShebangs tests/data/unit_tests/ssh/ssh
+    '';
+
   build-system = with python3Packages; [ hatchling ];
 
   nativeBuildInputs = [ glibcLocales ];
@@ -106,6 +112,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/unit_tests/test_publish_artifacts.py"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "SQL IDE for Your Terminal";
     homepage = "https://harlequin.sh";
