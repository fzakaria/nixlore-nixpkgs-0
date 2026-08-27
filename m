From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.cot: migrate to pyproject
Date: Thu, 27 Aug 2026 13:14:15 +0000
Message-ID: <557047.patch.25537b8288b5@nixpkgs.nixlore.dev>
In-Reply-To: <557047@nixpkgs.nixlore.dev>
References: <557047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557047/commits/25537b8288b5b7b8af5cf18edde95b41e6917f5e
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cot/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
index b7cfc0312dea..afad1d849138 100644
--- a/pkgs/development/python-modules/cot/default.nix
+++ b/pkgs/development/python-modules/cot/default.nix
@@ -4,7 +4,6 @@
   colorlog,
   fetchPypi,
   mock,
-  pyopenssl,
   pytest-mock,
   pytestCheckHook,
   pyvmomi,
@@ -21,7 +20,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "cot";
   version = "2.2.1";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -36,14 +35,13 @@ buildPythonPackage (finalAttrs: {
     versioneer
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     colorlog
     distutils
     pyvmomi
     requests
     standard-pkg-resources
     verboselogs
-    pyopenssl
   ];
 
   nativeCheckInputs = [
@@ -63,7 +61,6 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # Many tests require network access and/or ovftool (https://code.vmware.com/web/tool/ovf)
     # try enabling these tests with ovftool once/if it is added to nixpkgs
-    "HelperGenericTest"
     "TestCOTAddDisk"
     "TestCOTAddFile"
     "TestCOTEditHardware"
@@ -79,8 +76,6 @@ buildPythonPackage (finalAttrs: {
     "test_help"
     # Failing TestCOTDeployESXi tests
     "test_serial_fixup_stubbed"
-    "test_serial_fixup_stubbed_create"
-    "test_serial_fixup_stubbed_vm_not_found"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ "test_serial_fixup_invalid_host" ];
 
