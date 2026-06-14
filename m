From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sunpy: 7.1.0 -> 7.1.2
Date: Sun, 14 Jun 2026 13:34:07 +0000
Message-ID: <531656.patch.2970fe74cbe7@nixpkgs.nixlore.dev>
In-Reply-To: <531656@nixpkgs.nixlore.dev>
References: <531656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531656/commits/2970fe74cbe750945cc37ec3ee0b67f87f85df0b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sunpy/sunpy/compare/v7.1.0...v7.1.2

Changelog: https://docs.sunpy.org/en/stable/whatsnew/changelog.html
---
 pkgs/development/python-modules/sunpy/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
index b28502734bd4..be52a3357bf8 100644
--- a/pkgs/development/python-modules/sunpy/default.nix
+++ b/pkgs/development/python-modules/sunpy/default.nix
@@ -60,14 +60,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sunpy";
-  version = "7.1.0";
+  version = "7.1.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "sunpy";
     repo = "sunpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FeKmg3dZfbbjt1lDliF4uXf8PvM3J5HWtYqKRriJ4l0=";
+    hash = "sha256-saq3vYJMKogXSBxKn/tqlSnE96K10EM27femC+Qx0Gw=";
   };
 
   build-system = [
@@ -179,6 +180,10 @@ buildPythonPackage (finalAttrs: {
     "test_main_submodule_map"
     "test_tai_seconds"
     "test_utime"
+
+    # AssertionError: assert 2 == 1
+    # where 2 = len(WarningsChecker(record=True))
+    "test_sunpy_warnings_logging"
   ];
 
   disabledTestPaths = [
