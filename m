From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/40] python3Packages.python-troveclient: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:31:58 +0000
Message-ID: <549305.patch.975582a30fb1@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/975582a30fb1043eae46b8deb92ec91dddd3c549
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-troveclient/default.nix               | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/python-troveclient/default.nix b/pkgs/development/python-modules/python-troveclient/default.nix
index e45f4ca649b2..1361304d68f2 100644
--- a/pkgs/development/python-modules/python-troveclient/default.nix
+++ b/pkgs/development/python-modules/python-troveclient/default.nix
@@ -18,7 +18,7 @@
   setuptools,
   sphinxcontrib-apidoc,
   sphinxHook,
-  stestr,
+  stestrCheckHook,
   stevedore,
 }:
 
@@ -65,17 +65,13 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     httplib2
     requests-mock
-    stestr
+    stestrCheckHook
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    stestr run -e <(echo "
-    troveclient.tests.test_shell.ShellTest.test_help
-    troveclient.tests.test_shell.ShellTestKeystoneV3.test_help
-    ")
-    runHook postCheck
-  '';
+  disabledTests = [
+    "troveclient.tests.test_shell.ShellTest.test_help"
+    "troveclient.tests.test_shell.ShellTestKeystoneV3.test_help"
+  ];
 
   pythonImportsCheck = [ "troveclient" ];
 
