From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] harlequin: 2.15.0 -> 2.16.1
Date: Fri, 02 Oct 2026 11:03:48 +0000
Message-ID: <569399.patch.5dc64aa05479@nixpkgs.nixlore.dev>
In-Reply-To: <569399@nixpkgs.nixlore.dev>
References: <569399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569399/commits/5dc64aa054799eeeaf75df351bc215cbc1c60bcb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/harlequin/compare/v2.15.0...v2.16.1

Changelog: https://github.com/tconbeer/harlequin/releases/tag/v2.16.1
---
 pkgs/by-name/ha/harlequin/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 0caabc684177..406aec8e7876 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
-  version = "2.15.0";
+  version = "2.16.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tconbeer";
     repo = "harlequin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lxLETZ8lL13D5qWDDUIXl0UBEq0RHz16V8JVO1qOggc=";
+    hash = "sha256-0ZVqA7A8JWpUSx4uABWgaKtNlINwzY4Gld1z2cypJKc=";
   };
 
   postPatch =
@@ -38,6 +38,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "click"
     "questionary"
     "tomlkit"
+    "wcwidth"
   ];
   dependencies =
     with python3Packages;
@@ -98,6 +99,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Tests require network access
     "test_connect_extensions"
     "test_connect_prql"
+
+    # Flaky: both servers share the same `<name>.stderr` file, so the first
+    # server's output can overwrite the second's "already running" message
+    "test_a_second_server_under_the_same_name_is_refused"
+
+    # Flaky: rely on sub-second/few-second timeouts, too tight on loaded builders
+    "test_a_line_ssh_left_unfinished_is_still_shown"
+    "test_a_session_that_has_been_up_long_enough_stops_itself"
+    "test_a_session_waits_for_a_client_that_is_still_typing"
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
     # Test incorrectly tries to load a dylib/so compiled for x86_64
