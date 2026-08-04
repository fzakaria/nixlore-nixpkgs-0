From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/40] python3Packages.python-zunclient: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:32:01 +0000
Message-ID: <549305.patch.ffcdea26fd5b@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/ffcdea26fd5b9ef0ed4a61b2028526e8c1a53b50
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-zunclient/default.nix              | 32 ++++++++-----------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/python-zunclient/default.nix b/pkgs/development/python-modules/python-zunclient/default.nix
index 25b6b3c4f6e5..6776cd6344a8 100644
--- a/pkgs/development/python-modules/python-zunclient/default.nix
+++ b/pkgs/development/python-modules/python-zunclient/default.nix
@@ -13,7 +13,7 @@
   prettytable,
   setuptools,
   sphinxHook,
-  stestr,
+  stestrCheckHook,
   websocket-client,
 }:
 
@@ -58,24 +58,20 @@ buildPythonPackage rec {
     websocket-client
   ];
 
-  nativeCheckInputs = [ stestr ];
+  nativeCheckInputs = [ stestrCheckHook ];
 
-  checkPhase = ''
-    runHook preCheck
-    stestr run -e <(echo "
-      zunclient.tests.unit.test_shell.ShellTest.test_main_endpoint_internal
-      zunclient.tests.unit.test_shell.ShellTest.test_main_endpoint_public
-      zunclient.tests.unit.test_shell.ShellTest.test_main_env_region
-      zunclient.tests.unit.test_shell.ShellTest.test_main_no_region
-      zunclient.tests.unit.test_shell.ShellTest.test_main_option_region
-      zunclient.tests.unit.test_shell.ShellTestKeystoneV3.test_main_endpoint_internal
-      zunclient.tests.unit.test_shell.ShellTestKeystoneV3.test_main_endpoint_public
-      zunclient.tests.unit.test_shell.ShellTestKeystoneV3.test_main_env_region
-      zunclient.tests.unit.test_shell.ShellTestKeystoneV3.test_main_no_region
-      zunclient.tests.unit.test_shell.ShellTestKeystoneV3.test_main_option_region
-    ")
-    runHook postCheck
-  '';
+  disabledTests = [
+    "zunclient.tests.unit.test_shell.ShellTest.test_main_endpoint_internal"
+    "zunclient.tests.unit.test_shell.ShellTest.test_main_endpoint_public"
+    "zunclient.tests.unit.test_shell.ShellTest.test_main_env_region"
+    "zunclient.tests.unit.test_shell.ShellTest.test_main_no_region"
+    "zunclient.tests.unit.test_shell.ShellTest.test_main_option_region"
+    "zunclient.tests.unit.test_shell.ShellTestKeystoneV3.test_main_endpoint_internal"
+    "zunclient.tests.unit.test_shell.ShellTestKeystoneV3.test_main_endpoint_public"
+    "zunclient.tests.unit.test_shell.ShellTestKeystoneV3.test_main_env_region"
+    "zunclient.tests.unit.test_shell.ShellTestKeystoneV3.test_main_no_region"
+    "zunclient.tests.unit.test_shell.ShellTestKeystoneV3.test_main_option_region"
+  ];
 
   pythonImportsCheck = [ "zunclient" ];
 
