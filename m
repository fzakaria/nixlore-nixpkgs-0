From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harlequin: 2.9.0 -> 2.10.0
Date: Tue, 25 Aug 2026 17:42:12 +0000
Message-ID: <556467.patch.b47c7f5ae6eb@nixpkgs.nixlore.dev>
In-Reply-To: <556467@nixpkgs.nixlore.dev>
References: <556467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556467/commits/b47c7f5ae6eba9d735cdd27225bef8aced2bf9ad
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/harlequin/compare/v2.9.0...v2.10.0

Changelog: https://github.com/tconbeer/harlequin/releases/tag/v2.10.0
---
 pkgs/by-name/ha/harlequin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 8ec80a3924f1..a5e71d3d81d0 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
-  version = "2.9.0";
+  version = "2.10.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tconbeer";
     repo = "harlequin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3GpchONAU+FAFh82E1vZ2tXqo536qpQaVbECyjnH6K4=";
+    hash = "sha256-TD6i+nlZncr8yNGYsEqIuRbYU/5DoHIoDaHih4S/7Vw=";
   };
 
   build-system = with python3Packages; [ hatchling ];
@@ -32,14 +32,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "click"
     "questionary"
     "tomlkit"
-    "textual-fastdatatable"
   ];
   dependencies =
     with python3Packages;
     [
       click
       duckdb
-      pandas
+      msgspec
       platformdirs
       pyarrow
       pyperclip
@@ -68,6 +67,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3Packages; [
     flaky
+    jsonschema
     pytest-asyncio
     pytest-textual-snapshot
     pytest-xdist
