From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pypsrp: modernize
Date: Thu, 19 Feb 2026 20:30:51 +0000
Message-ID: <492237.patch.f8e3615a7c71@nixpkgs.nixlore.dev>
In-Reply-To: <492237@nixpkgs.nixlore.dev>
References: <492237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492237/commits/f8e3615a7c715b9a85619139f36cad4818fc0df4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypsrp/default.nix         | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pypsrp/default.nix b/pkgs/development/python-modules/pypsrp/default.nix
index 80fa099f3c8a..f3e6a2cfa541 100644
--- a/pkgs/development/python-modules/pypsrp/default.nix
+++ b/pkgs/development/python-modules/pypsrp/default.nix
@@ -14,10 +14,11 @@
   pyyaml,
   requests,
   requests-credssp,
+  setuptools,
   xmldiff,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pypsrp";
   version = "0.9.0";
   pyproject = true;
@@ -25,11 +26,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jborean93";
     repo = "pypsrp";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-EFe587tLTlNEzxhACtlbB0FspDOUvfF3ly0DRtAomuY=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     cryptography
     httpcore
     httpx
@@ -38,13 +41,6 @@ buildPythonPackage rec {
     requests
   ];
 
-  nativeCheckInputs = [
-    pytest-mock
-    pytestCheckHook
-    pyyaml
-    xmldiff
-  ];
-
   optional-dependencies = {
     credssp = [ requests-credssp ];
     kerberos = pyspnego.optional-dependencies.kerberos;
@@ -52,6 +48,13 @@ buildPythonPackage rec {
     ssh = [ asyncssh ];
   };
 
+  nativeCheckInputs = [
+    pytest-mock
+    pytestCheckHook
+    pyyaml
+    xmldiff
+  ];
+
   pythonImportsCheck = [ "pypsrp" ];
 
   disabledTests = [
@@ -64,8 +67,8 @@ buildPythonPackage rec {
   meta = {
     description = "PowerShell Remoting Protocol Client library";
     homepage = "https://github.com/jborean93/pypsrp";
-    changelog = "https://github.com/jborean93/pypsrp/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/jborean93/pypsrp/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
