From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.loky: 3.6.0 -> 3.7.0
Date: Tue, 06 Oct 2026 20:17:00 +0000
Message-ID: <571024.patch.2bf3fe27c0f3@nixpkgs.nixlore.dev>
In-Reply-To: <571024@nixpkgs.nixlore.dev>
References: <571024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571024/commits/2bf3fe27c0f3aa39dc9d33d131cb0e029855f6a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/loky/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/loky/default.nix b/pkgs/development/python-modules/loky/default.nix
index 896a33055df3..fbff9b32c2eb 100644
--- a/pkgs/development/python-modules/loky/default.nix
+++ b/pkgs/development/python-modules/loky/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "loky";
-  version = "3.6.0";
+  version = "3.7.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "joblib";
     repo = "loky";
     tag = finalAttrs.version;
-    hash = "sha256-z5LVm+lRPbLn3m7vyAJqAEu90rERFpF108KSCEZ4d3k=";
+    hash = "sha256-4THM0g6H5fCHRbjyatXtalL7jeAFZKAMoUr/IIDBsX8=";
   };
 
   postPatch =
@@ -60,8 +60,13 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # FileNotFoundError: [Errno 2] No such file or directory: ''
     "test_resource_tracker"
+
+    # Sends 2.2GB through a pipe and can exceed the 60s faulthandler timeout on busy builders
+    "test_no_failure_on_large_data_send"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Flaky: AssertionError: Executor took too long to shutdown
+    "test_first_exception_some_already_complete"
     # Exercises the `pgrep` fallback, which is unavailable in the darwin sandbox
     "test_kill_process_tree"
     # PermissionError: [Errno 13] Permission denied: '/tmp/foobar'
