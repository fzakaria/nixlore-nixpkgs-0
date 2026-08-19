From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.cirq: modernize
Date: Wed, 19 Aug 2026 16:09:03 +0000
Message-ID: <554353.patch.2698c470b008@nixpkgs.nixlore.dev>
In-Reply-To: <554353@nixpkgs.nixlore.dev>
References: <554353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554353/commits/2698c470b00835f41078b02526e787bb031889c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cirq/default.nix            | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
index f5cd8c4eafe7..270b6883cda8 100644
--- a/pkgs/development/python-modules/cirq/default.nix
+++ b/pkgs/development/python-modules/cirq/default.nix
@@ -1,22 +1,17 @@
 {
   buildPythonPackage,
-
-  # build-system
-  setuptools,
-
-  # dependencies
   cirq-aqt,
   cirq-core,
   cirq-google,
   cirq-ionq,
   cirq-pasqal,
   cirq-web,
-
-  # tests
+  pytest-benchmark,
   pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "cirq";
   pyproject = true;
   inherit (cirq-core) version src meta;
@@ -33,7 +28,10 @@ buildPythonPackage {
   ];
 
   # pythonImportsCheck = [ "cirq" "cirq.Circuit" ];  # cirq's importlib hook doesn't work here
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-benchmark
+    pytestCheckHook
+  ];
 
   # Don't run submodule or development tool tests
   disabledTestPaths = [
@@ -45,4 +43,4 @@ buildPythonPackage {
     "cirq-web"
     "dev_tools"
   ];
-}
+})
