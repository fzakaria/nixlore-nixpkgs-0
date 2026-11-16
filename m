From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cloudsplaining: 0.8.2 -> 0.9.1
Date: Mon, 16 Nov 2026 01:37:33 +0000
Message-ID: <588841.patch.49061d4e812b@nixpkgs.nixlore.dev>
In-Reply-To: <588841@nixpkgs.nixlore.dev>
References: <588841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588841/commits/49061d4e812b97e6fcf7edf450f7fad92e0ebe0d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/salesforce/cloudsplaining/releases/tag/0.9.1
---
 .../python-modules/cloudsplaining/default.nix | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cloudsplaining/default.nix b/pkgs/development/python-modules/cloudsplaining/default.nix
index f891984e6085..2530e5bd328d 100644
--- a/pkgs/development/python-modules/cloudsplaining/default.nix
+++ b/pkgs/development/python-modules/cloudsplaining/default.nix
@@ -4,33 +4,39 @@
   botocore,
   buildPythonPackage,
   cached-property,
-  click,
   click-option-group,
+  click,
   fetchFromGitHub,
   jinja2,
   markdown,
+  moto,
   policy-sentry,
   pytestCheckHook,
   pyyaml,
   schema,
-  setuptools,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "cloudsplaining";
-  version = "0.8.2";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "salesforce";
     repo = "cloudsplaining";
     tag = version;
-    hash = "sha256-Abp/uvH1IYO/rb2o+7uI0Ef6q7K6T0kN1mo+Qit438E=";
+    hash = "sha256-10iUNeSn71o6B4DRrCt6Yw7b/2bwCd0ZFyf9LwMAM6U=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build~=0.11.0" "uv_build"
+  '';
+
   pythonRelaxDeps = true;
 
-  build-system = [ setuptools ];
+  build-system = [ uv-build ];
 
   dependencies = [
     boto3
@@ -45,7 +51,10 @@ buildPythonPackage rec {
     schema
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    moto
+    pytestCheckHook
+  ];
 
   disabledTests = [
     "test_policy_expansion"
