From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 2.24.0 -> 2.24.2
Date: Wed, 19 Aug 2026 20:58:18 +0000
Message-ID: <554469.patch.62bfc0a7535b@nixpkgs.nixlore.dev>
In-Reply-To: <554469@nixpkgs.nixlore.dev>
References: <554469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554469/commits/62bfc0a7535b7941dcdc342f818b87d1da9cad20
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/mistralai/mistral-vibe/compare/v2.24.0...v2.24.3

Changelog: https://github.com/mistralai/mistral-vibe/releases/tag/v2.24.3
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 988a1650a925..94eb706994e1 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.24.0";
+  version = "2.24.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ux5W+9mtvAdlINQfr58Fft4OtpqjoYQrQe3XZwhvovc=";
+    hash = "sha256-gDQl5UjSOyXg3l9yD1CXhfrSbUWUDYoquVvc2K4nv14=";
   };
 
   build-system = with python3Packages; [
@@ -104,6 +104,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       rich
       rpds-py
       sentry-sdk
+      setproctitle
       six
       smmap
       sounddevice
@@ -151,7 +152,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   disabledTests = [
     # vibe is spawned in a sub-process and fails to import `mcp`
     # ModuleNotFoundError: No module named 'mcp'
-    "TestMCPConnectionPoolIntegration"
+    "test_aclose_terminates_real_subprocess"
+    "test_persists_real_subprocess_state_across_calls"
 
     # AssertionError: assert '32:2617357:1782120467963161870:7' != '32:2617357:1782120467963161870:7'
     "test_changes_when_file_changes"
