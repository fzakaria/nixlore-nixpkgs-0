From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.pyvo: 1.8.1 -> 1.9.1
Date: Fri, 14 Aug 2026 10:12:32 +0000
Message-ID: <552608.patch.3f63a18ec557@nixpkgs.nixlore.dev>
In-Reply-To: <552608@nixpkgs.nixlore.dev>
References: <552608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552608/commits/3f63a18ec55755364e4cbcb43b11a04f23e2a40a
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astropy/pyvo/compare/v1.8.1...v1.9.1

Changelog: https://github.com/astropy/pyvo/blob/main/CHANGES.rst
---
 .../python-modules/pyvo/default.nix           | 60 ++++++++++++++-----
 1 file changed, 45 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pyvo/default.nix b/pkgs/development/python-modules/pyvo/default.nix
index 867afdd66def..e65328deb768 100644
--- a/pkgs/development/python-modules/pyvo/default.nix
+++ b/pkgs/development/python-modules/pyvo/default.nix
@@ -1,25 +1,40 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   astropy,
+  requests,
+
+  # optional dependencies
   pillow,
+  defusedxml,
+
+  # testing
   pytestCheckHook,
   pytest-astropy,
-  requests,
+  pytest-timeout,
+  pytest-doctestplus,
   requests-mock,
-  setuptools,
-  setuptools-scm,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvo";
-  version = "1.8.1";
+  version = "1.9.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-08xgqj00FtIsieRloE36n1IQhf3VIozOLP/S/uOp5wk=";
+  src = fetchFromGitHub {
+    owner = "astropy";
+    repo = finalAttrs.pname;
+    # A few commits above 1.9.1 to include https://github.com/astropy/pyvo/pull/757,
+    # which fixes tests
+    rev = "6c5311c06cd04cf0c56f648ccdae50338cc351a2";
+    hash = "sha256-kqYA/qgqTZe4GwOwtzIKy/X3mrVukn7mq3CiqJIWI+A=";
   };
 
   build-system = [
@@ -32,12 +47,27 @@ buildPythonPackage (finalAttrs: {
     requests
   ];
 
+  optional-dependencies = {
+    all = [
+      pillow
+      defusedxml
+    ];
+    test = [
+      pytest-astropy
+      pytest-timeout
+      pytest-doctestplus
+      requests-mock
+    ];
+  };
+
   nativeCheckInputs = [
-    pillow
     pytestCheckHook
-    pytest-astropy
-    requests-mock
-  ];
+  ]
+  ++ (with finalAttrs.passthru.optional-dependencies; all ++ test);
+
+  preCheck = ''
+    export HOME="$TMPDIR"
+  '';
 
   pytestFlags = [
     "-o"
@@ -51,11 +81,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pyvo" ];
 
-  meta = {
+  meta = with lib; {
     description = "Astropy affiliated package for accessing Virtual Observatory data and services";
     homepage = "https://github.com/astropy/pyvo";
     changelog = "https://github.com/astropy/pyvo/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ smaret ];
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ smaret ];
   };
 })
