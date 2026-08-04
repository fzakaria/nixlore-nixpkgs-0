From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/40] python3Packages.pbr: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:31:48 +0000
Message-ID: <549305.patch.d1752926f192@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/d1752926f1924cb44b47e07a5ceb271b8a4b5b61
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pbr/tests.nix | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pbr/tests.nix b/pkgs/development/python-modules/pbr/tests.nix
index 9f46dfe83b18..7bdbd43bade6 100644
--- a/pkgs/development/python-modules/pbr/tests.nix
+++ b/pkgs/development/python-modules/pbr/tests.nix
@@ -5,7 +5,7 @@
   gnupg,
   pbr,
   sphinx,
-  stestr,
+  stestrCheckHook,
   testresources,
   testscenarios,
   virtualenv,
@@ -35,22 +35,20 @@ buildPythonPackage {
     git
     gnupg
     sphinx
-    stestr
+    stestrCheckHook
     testresources
     testscenarios
     virtualenv
     wheel
   ];
 
-  checkPhase = ''
-    stestr run -e <(echo "
-    pbr.tests.test_core.TestCore.test_console_script_develop
-    pbr.tests.functional.test_console_scripts.TestConsoleScripts.test_console_script_install
-    pbr.tests.functional.test_wsgi_scripts.TestWsgiScripts.test_with_argument
-    pbr.tests.functional.test_wsgi_scripts.TestWsgiScripts.test_wsgi_script_run
+  disabledTests = [
+    "pbr.tests.functional.test_console_scripts.TestConsoleScripts.test_console_script_install"
+    "pbr.tests.functional.test_wsgi_scripts.TestWsgiScripts.test_with_argument"
+    "pbr.tests.functional.test_wsgi_scripts.TestWsgiScripts.test_wsgi_script_run"
+    "pbr.tests.test_core.TestCore.test_console_script_develop"
     # Tests are failing because of fixture timeouts
-    pbr.tests.functional.test_pep517.TestPEP517Support.test_pep_517_support
-    pbr.tests.functional.test_requirements.TestRequirementParsing.test_requirement_parsing
-    ")
-  '';
+    "pbr.tests.functional.test_pep517.TestPEP517Support.test_pep_517_support"
+    "pbr.tests.functional.test_requirements.TestRequirementParsing.test_requirement_parsing"
+  ];
 }
