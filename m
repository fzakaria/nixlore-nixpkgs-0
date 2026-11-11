From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python3Packages.datalab-platform: move full test suite to passthru
Date: Wed, 11 Nov 2026 17:48:58 +0000
Message-ID: <586824.patch.368554e0736f@nixpkgs.nixlore.dev>
In-Reply-To: <586824@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824/commits/368554e0736fc3fb4712885c32974f9816afe24c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../datalab-platform/default.nix              | 46 ++++++++++++++-----
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
index dd7a1d0a4491..eaf67595def1 100644
--- a/pkgs/development/python-modules/datalab-platform/default.nix
+++ b/pkgs/development/python-modules/datalab-platform/default.nix
@@ -43,12 +43,17 @@
   opencv-python-headless,
   pyinstaller,
   pyqt5,
-  httpx,
-  pytest,
-  pytest-xvfb,
 
   # tests
+  httpx2,
+  pytest,
+  pytest-xvfb,
   pytestCheckHook,
+  versionCheckHook,
+  websockets,
+
+  fullTestSuite ? false,
+  datalab-platform, # self
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -96,9 +101,14 @@ buildPythonPackage (finalAttrs: {
     sigima
     uvicorn
   ]
+  ++ uvicorn.optional-dependencies.standard
   ++ finalAttrs.passthru.optional-dependencies.qt
-  # required for `bin/datalab-{demo,tests}`
-  ++ finalAttrs.passthru.optional-dependencies.test;
+  ++ lib.optionals fullTestSuite [
+    # test dependencies - required for bin/datalab-tests
+    pytest
+    httpx2
+    pyyaml
+  ];
 
   optional-dependencies = {
     dev = [
@@ -130,11 +140,6 @@ buildPythonPackage (finalAttrs: {
     qt = [
       pyqt5
     ];
-    test = [
-      httpx
-      pytest
-      pytest-xvfb
-    ];
   };
 
   pythonRelaxDeps = [
@@ -148,15 +153,32 @@ buildPythonPackage (finalAttrs: {
     "datalab"
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+
   nativeCheckInputs = [
+    httpx2
     pytestCheckHook
   ]
-  ++ finalAttrs.passthru.optional-dependencies.test;
+  ++ lib.optionals fullTestSuite [
+    pytest-xvfb
+    ruff
+    websockets
+  ];
 
-  pytestFlags = [
+  # running the full test suite takes ~20 minutes, moved to passthru.tests
+  pytestFlags = lib.optionals (!fullTestSuite) [
     "--collect-only"
   ];
 
+  passthru.tests.full = datalab-platform.override { fullTestSuite = true; };
+
+  postInstall = lib.optionalString (!fullTestSuite) ''
+    rm $out/bin/datalab-tests
+  '';
+
   dontWrapQtApps = true;
 
   preFixup = ''
