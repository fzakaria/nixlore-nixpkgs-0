From: "Daniel Laing" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] f
Date: Fri, 11 Dec 2026 10:13:13 +0000
Message-ID: <600724.patch.237dcd55f0d0@nixpkgs.nixlore.dev>
In-Reply-To: <600724@nixpkgs.nixlore.dev>
References: <600724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600724/commits/237dcd55f0d09e52cb1dc8acb099badb79c3fe10
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mycli/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index 30a87347f93a..0db3dd9f04e1 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -39,7 +39,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools-scm
   ];
 
-  dependencies = with python3Packages;
+  dependencies =
+    with python3Packages;
     [
       cli-helpers
       click
@@ -61,16 +62,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
       wcwidth
     ]
     ++ cli-helpers.optional-dependencies.styles
-    ++ [yaspin];
+    ++ [ yaspin ];
 
-  nativeCheckInputs =
-    [
-      writableTmpDirAsHomeHook
-    ]
-    ++ (with python3Packages; [
-      pytestCheckHook
-      pytest-random-order
-    ]);
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ]
+  ++ (with python3Packages; [
+    pytestCheckHook
+    pytest-random-order
+  ]);
 
   disabledTestPaths = [
     # require optional polars dependency (not packaged)
@@ -97,6 +97,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
     homepage = "http://mycli.net";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [jojosch];
+    maintainers = with lib.maintainers; [ jojosch ];
   };
 })
