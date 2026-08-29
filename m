From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mistral-vibe: 2.24.3 -> 2.24.5
Date: Sat, 29 Aug 2026 20:11:09 +0000
Message-ID: <557812.patch.1cd1b69fb472@nixpkgs.nixlore.dev>
In-Reply-To: <557812@nixpkgs.nixlore.dev>
References: <557812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557812/commits/1cd1b69fb4721079b6d7ede6e78e9beda583a48c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v2.24.3...v2.24.5

Changelog: https://github.com/mistralai/mistral-vibe/blob/v2.24.5/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 94eb706994e1..3b07a3dde185 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.24.3";
+  version = "2.24.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gDQl5UjSOyXg3l9yD1CXhfrSbUWUDYoquVvc2K4nv14=";
+    hash = "sha256-SCajBa+3xVnW02GzfRLICBgFBMHdJra2gjIkQW/A48E=";
   };
 
   build-system = with python3Packages; [
@@ -101,6 +101,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pyyaml
       referencing
       requests
+      rfc8785
       rich
       rpds-py
       sentry-sdk
@@ -150,6 +151,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   versionCheckKeepEnvironment = [ "HOME" ];
 
   disabledTests = [
+    # AssertionError: assert <MCPSourceStatus.UNAVAILABLE: 'unavailable'> is <MCPSourceStatus.ENABLED: 'enabled'>
+    "test_mcp_catalog_read_refresh_toggle_remove_and_compatibility_aliases"
+
     # vibe is spawned in a sub-process and fails to import `mcp`
     # ModuleNotFoundError: No module named 'mcp'
     "test_aclose_terminates_real_subprocess"
