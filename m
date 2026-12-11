From: "Daniel Laing" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mycli: Relax pycryptodomex dependency
Date: Fri, 11 Dec 2026 10:13:12 +0000
Message-ID: <600724.patch.e0b442356704@nixpkgs.nixlore.dev>
In-Reply-To: <600724@nixpkgs.nixlore.dev>
References: <600724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600724/commits/e0b44235670438bc3f39b71cd93b9cd01e33ffea
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211101312.fIB74vDIjbtxFBzEI4KIK90yQY8Y9lQobdZ56T_uC0I@z>

---
 pkgs/by-name/my/mycli/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index bbe91377222d..30a87347f93a 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -4,7 +4,6 @@
   python3Packages,
   writableTmpDirAsHomeHook,
 }:
-
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mycli";
   version = "2.20.0";
@@ -22,6 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   };
 
   pythonRelaxDeps = [
+    "pycryptodomex"
     "pygments"
     "pymysql"
     "wcwidth"
@@ -39,8 +39,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools-scm
   ];
 
-  dependencies =
-    with python3Packages;
+  dependencies = with python3Packages;
     [
       cli-helpers
       click
@@ -62,15 +61,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
       wcwidth
     ]
     ++ cli-helpers.optional-dependencies.styles
-    ++ [ yaspin ];
+    ++ [yaspin];
 
-  nativeCheckInputs = [
-    writableTmpDirAsHomeHook
-  ]
-  ++ (with python3Packages; [
-    pytestCheckHook
-    pytest-random-order
-  ]);
+  nativeCheckInputs =
+    [
+      writableTmpDirAsHomeHook
+    ]
+    ++ (with python3Packages; [
+      pytestCheckHook
+      pytest-random-order
+    ]);
 
   disabledTestPaths = [
     # require optional polars dependency (not packaged)
@@ -97,6 +97,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
     homepage = "http://mycli.net";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = with lib.maintainers; [jojosch];
   };
 })
