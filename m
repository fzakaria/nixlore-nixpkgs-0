From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.dtschema: enable tests
Date: Sun, 18 Jan 2026 04:10:42 +0000
Message-ID: <481221.patch.d7c774fcf728@nixpkgs.nixlore.dev>
In-Reply-To: <481221@nixpkgs.nixlore.dev>
References: <481221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481221/commits/d7c774fcf728dd6156a17f7cb49f2dd44fdd9de2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dtschema/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index 56b28a5ac4f4..1cd18560ac39 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -8,6 +8,8 @@
   ruamel-yaml,
   setuptools-scm,
   libfdt,
+  pytestCheckHook,
+  dtc,
 }:
 
 buildPythonPackage rec {
@@ -31,11 +33,15 @@ buildPythonPackage rec {
     libfdt
   ];
 
-  # Module has no tests
-  doCheck = false;
-
   pythonImportsCheck = [ "dtschema" ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    dtc
+  ];
+
+  enabledTestPaths = [ "test/test-dt-validate.py" ];
+
   meta = {
     description = "Tooling for devicetree validation using YAML and jsonschema";
     homepage = "https://github.com/devicetree-org/dt-schema/";
