From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.kestra: 1.3.0 -> 2.0.0
Date: Sat, 03 Oct 2026 09:17:35 +0000
Message-ID: <569724.patch.5277c5214777@nixpkgs.nixlore.dev>
In-Reply-To: <569724@nixpkgs.nixlore.dev>
References: <569724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569724/commits/5277c5214777446b9d8a3aaae396e503a20c4daa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kestra/default.nix         | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
index 9b3d0f252cbb..af45426c2f2d 100644
--- a/pkgs/development/python-modules/kestra/default.nix
+++ b/pkgs/development/python-modules/kestra/default.nix
@@ -2,49 +2,59 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
-  requests,
+
+  # dependencies
   amazon-ion,
   python-dateutil,
-  pytestCheckHook,
+  requests,
+
+  # tests
   pytest-mock,
+  pytestCheckHook,
   requests-mock,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "kestra";
-  version = "1.3.0";
+  version = "2.0.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kestra-io";
     repo = "libs";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Z03wLcu0tDe0UJgY9bLX+ozACpgGBPg99W67m3MsStc=";
+    # No tags for 2.0.0. This is the commit corresponding to 2.0.0 on PyPI
+    rev = "b21cb7bde0ab77755d617cccc46dab4db631fdcf";
+    hash = "sha256-TdlztAih/SZdl3UWa/+SLwFGJ9lbQYcHC7moiUIcaOU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
 
+  # setup.py reads the version from the environment (defaults to 0.0.0)
+  env.VERSION = finalAttrs.version;
+
   build-system = [ setuptools ];
 
   dependencies = [
-    requests
     amazon-ion
     python-dateutil
+    requests
   ];
 
   pythonImportsCheck = [ "kestra" ];
 
   nativeCheckInputs = [
+    pytest-mock
     pytestCheckHook
     requests-mock
-    pytest-mock
   ];
 
   meta = {
     description = "Infinitely scalable orchestration and scheduling platform, creating, running, scheduling, and monitoring millions of complex pipelines";
     homepage = "https://github.com/kestra-io/libs";
-    changelog = "https://github.com/kestra-io/libs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ DataHearth ];
   };
