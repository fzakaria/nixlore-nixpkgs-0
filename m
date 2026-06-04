From: "C4 Patino" <c4patino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harlequin: add withOdbcAdapter flag, skip spec options test
Date: Thu, 04 Jun 2026 00:25:16 +0000
Message-ID: <527799.patch.70a303c35dcd@nixpkgs.nixlore.dev>
In-Reply-To: <527799@nixpkgs.nixlore.dev>
References: <527799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527799/commits/70a303c35dcd77d9294b0e539dda624a197ce994
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 406aec8e7876..acfedcc450a5 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -9,8 +9,8 @@
   writableTmpDirAsHomeHook,
   withPostgresAdapter ? true,
   withBigQueryAdapter ? true,
+  withOdbcAdapter ? true,
 }:
-
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
   version = "2.16.1";
@@ -61,7 +61,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
       wcwidth
     ]
     ++ lib.optionals withPostgresAdapter [ harlequin-postgres ]
-    ++ lib.optionals withBigQueryAdapter [ harlequin-bigquery ];
+    ++ lib.optionals withBigQueryAdapter [ harlequin-bigquery ]
+    ++ lib.optionals withOdbcAdapter [ harlequin-odbc ];
 
   pythonImportsCheck = [
     "harlequin"
@@ -112,6 +113,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
     # Test incorrectly tries to load a dylib/so compiled for x86_64
     "test_load_extension"
+  ]
+  ++ lib.optionals withOdbcAdapter [
+    # harlequin-odbc declares no adapter options (its connection string is a
+    # positional argument), and this test requires every installed adapter to
+    # declare at least one.
+    "test_spec_covers_every_installed_adapter"
   ];
 
   disabledTestPaths = [
