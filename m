From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_python3Packages.cyclonedds-python:_0.11.0_=E2=86=92?= =?utf-8?q?_11.0.1?=
Date: Fri, 17 Jul 2026 09:47:20 +0000
Message-ID: <542894.patch.eca2603fcda3@nixpkgs.nixlore.dev>
In-Reply-To: <542894@nixpkgs.nixlore.dev>
References: <542894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542894/commits/eca2603fcda3ccfec50009fd2721afca7fa3c163
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cyclonedds-python/default.nix     | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cyclonedds-python/default.nix b/pkgs/development/python-modules/cyclonedds-python/default.nix
index 1b002fdd20c8..09c15f57c906 100644
--- a/pkgs/development/python-modules/cyclonedds-python/default.nix
+++ b/pkgs/development/python-modules/cyclonedds-python/default.nix
@@ -8,6 +8,7 @@
   rich-click,
 
   pytestCheckHook,
+  pytest-asyncio,
   pytest-mock,
   pytest-cov-stub,
   pythonOlder,
@@ -15,23 +16,19 @@
 
 buildPythonPackage rec {
   pname = "cyclonedds-python";
-  version = "0.11.0";
+  version = "11.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eclipse-cyclonedds";
     repo = "cyclonedds-python";
     tag = version;
-    hash = "sha256-MN3Z5gqsD+cr5Awmsia9+uCHL/a2KQP2uMS13rVc1Hw=";
+    hash = "sha256-kHAk2cJOMkCcP4Zje28Ew0B1/dHCJsz5KC5SJqXJj2o=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
         --replace-fail "pytest-cov" ""
-  ''
-  + lib.optionalString (!pythonOlder "3.13") ''
-    substituteInPlace clayer/pysertype.c \
-        --replace-fail "_Py_IsFinalizing()" "Py_IsFinalizing()"
   '';
 
   disabledTests = lib.optionals (!pythonOlder "3.13") [
@@ -50,12 +47,15 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-asyncio
     pytest-mock
     pytest-cov-stub
   ];
 
   disabled = (!pythonOlder "3.14");
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Python binding for Eclipse Cyclone DDS";
     homepage = "https://github.com/eclipse-cyclonedds/cyclonedds-python";
