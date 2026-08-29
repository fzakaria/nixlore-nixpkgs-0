From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] pre-commit: enable nodejs tests on i686-linux
Date: Sat, 29 Aug 2026 17:01:51 +0000
Message-ID: <557750.patch.6d01357d4a09@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750/commits/6d01357d4a090194dafd71550cab6eaf102204d4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index a2b4ee3b8ef3..a3437192ed3d 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -59,6 +59,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     cargo
     gitMinimal
     go
+    nodejs
     perl
     versionCheckHook
     writableTmpDirAsHomeHook
@@ -78,11 +79,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     coursier
     # i686-linux: dotnet-sdk not available
     dotnet-sdk
-    # nodejs can be moved back to the main nativeCheckInputs list once this
-    # issue is fixed: <https://github.com/NixOS/nixpkgs/issues/387658>. When nodejs gets
-    # moved back to the main nativeCheckInputs list, don’t forget to re-enable the
-    # Node.js-related tests that are currently disabled on i686-linux.
-    nodejs
   ];
 
   postPatch = ''
@@ -211,11 +207,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_dotnet_"
     # From coursier_test.py:
     "test_error_if_no_deps_or_channel"
-    # From node_test.py:
-    "test_healthy_system_node"
-    "test_unhealthy_if_system_node_goes_missing"
-    "test_node_hook_system"
-    "test_node_with_user_config_set"
   ];
 
   pythonImportsCheck = [
