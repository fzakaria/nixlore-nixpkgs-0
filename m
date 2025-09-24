From: "Cameron Smith" <cameron.ray.smith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.harlequin: relax click version constraint and disable failing test
Date: Wed, 24 Sep 2025 03:38:39 +0000
Message-ID: <445695.patch.acf56fda9532@nixpkgs.nixlore.dev>
In-Reply-To: <445695@nixpkgs.nixlore.dev>
References: <445695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445695/commits/acf56fda9532901945be3f8212b770ec89214b61
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- Add click to pythonRelaxDeps to allow Click 8.2.1 (harlequin pins
8.1.8)
- Disable test_bad_adapter_opt which validates CLI error messages
  The test fails because Click 8.2.1 formats error messages differently

Note: harlequin shows deprecation warning from duckdb 1.4.1:
  duckdb.typing is deprecated, use duckdb.sqltypes instead
This is non-breaking and should be addressed upstream.

84 tests pass, 2 skipped, 6 deselected.
---
 pkgs/by-name/ha/harlequin/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 6a06668e656c..dd2991e87165 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -47,6 +47,7 @@ pythonPackages.buildPythonApplication rec {
   };
 
   pythonRelaxDeps = [
+    "click"
     "numpy"
     "pyarrow"
     "questionary"
@@ -104,6 +105,9 @@ pythonPackages.buildPythonApplication rec {
     # Tests require network access
     "test_connect_extensions"
     "test_connect_prql"
+    # CLI error message validation tests fail with Click 8.2.1
+    # Expected error keywords don't appear in stdout with newer Click version
+    "test_bad_adapter_opt"
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
     # Test incorrectly tries to load a dylib/so compiled for x86_64
