From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: mark as broken on darwin (last successful Hydra build 2025)
Date: Thu, 24 Sep 2026 16:35:18 +0000
Message-ID: <566570.patch.a55fad909aaf@nixpkgs.nixlore.dev>
In-Reply-To: <566570@nixpkgs.nixlore.dev>
References: <566570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566570/commits/a55fad909aafb6f1eb8c20128b1cdaaad172e12f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monosat/package.nix                          | 2 ++
 pkgs/development/python-modules/filterpy/default.nix         | 3 +++
 pkgs/development/python-modules/graphite-web/default.nix     | 2 ++
 pkgs/development/python-modules/hmmlearn/default.nix         | 3 +++
 pkgs/development/python-modules/kestra/default.nix           | 3 +++
 pkgs/development/python-modules/pulsar-client/default.nix    | 5 +++++
 pkgs/development/python-modules/pyamg/default.nix            | 3 ++-
 pkgs/development/python-modules/pysmbc/default.nix           | 3 +++
 pkgs/development/python-modules/pywebview/default.nix        | 2 ++
 .../python-modules/requirements-detector/default.nix         | 3 +++
 10 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/monosat/package.nix b/pkgs/by-name/mo/monosat/package.nix
index 4ae627accfb3..fb7fbbcebca5 100644
--- a/pkgs/by-name/mo/monosat/package.nix
+++ b/pkgs/by-name/mo/monosat/package.nix
@@ -47,6 +47,8 @@ let
     license = if includeGplCode then lib.licenses.gpl2 else lib.licenses.mit;
     homepage = "https://github.com/sambayless/monosat";
     maintainers = [ lib.maintainers.acairncross ];
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
   };
 
   core = stdenv.mkDerivation {
diff --git a/pkgs/development/python-modules/filterpy/default.nix b/pkgs/development/python-modules/filterpy/default.nix
index 110d3b136b0d..1949c21bedbe 100644
--- a/pkgs/development/python-modules/filterpy/default.nix
+++ b/pkgs/development/python-modules/filterpy/default.nix
@@ -8,6 +8,7 @@
   matplotlib,
   pytestCheckHook,
   isPy3k,
+  stdenv, # for meta.broken
 }:
 
 buildPythonPackage {
@@ -46,5 +47,7 @@ buildPythonPackage {
     description = "Kalman filtering and optimal estimation library";
     license = lib.licenses.mit;
     maintainers = [ ];
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index 05c0c0d745e8..1982c68d6739 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -127,5 +127,7 @@ buildPythonPackage {
     maintainers = with lib.maintainers; [
       basvandijk
     ];
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/development/python-modules/hmmlearn/default.nix b/pkgs/development/python-modules/hmmlearn/default.nix
index 6cd0ef2cc9c8..2ab1afc02de0 100644
--- a/pkgs/development/python-modules/hmmlearn/default.nix
+++ b/pkgs/development/python-modules/hmmlearn/default.nix
@@ -10,6 +10,7 @@
   setuptools-scm,
   cython,
   pytestCheckHook,
+  stdenv, # for meta.broken
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -56,5 +57,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/hmmlearn/hmmlearn";
     license = lib.licenses.bsd3;
     maintainers = [ ];
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
index 9b3d0f252cbb..ad85a67c916e 100644
--- a/pkgs/development/python-modules/kestra/default.nix
+++ b/pkgs/development/python-modules/kestra/default.nix
@@ -9,6 +9,7 @@
   pytestCheckHook,
   pytest-mock,
   requests-mock,
+  stdenv, # for meta.broken
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -47,5 +48,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/kestra-io/libs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ DataHearth ];
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
index cc79373e4e85..6c0387135012 100644
--- a/pkgs/development/python-modules/pulsar-client/default.nix
+++ b/pkgs/development/python-modules/pulsar-client/default.nix
@@ -24,6 +24,9 @@
 
   # tests
   unittestCheckHook,
+
+  # for meta.broken
+  stdenv,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -96,5 +99,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/apache/pulsar-client-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ ];
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/development/python-modules/pyamg/default.nix b/pkgs/development/python-modules/pyamg/default.nix
index da6f484b11f5..1d28cf02c0ca 100644
--- a/pkgs/development/python-modules/pyamg/default.nix
+++ b/pkgs/development/python-modules/pyamg/default.nix
@@ -60,6 +60,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/pyamg/pyamg/blob/v${version}/changelog.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ stephen-huan ];
-    broken = stdenv.hostPlatform.isDarwin && lib.versionAtLeast python.version "3.14";
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/development/python-modules/pysmbc/default.nix b/pkgs/development/python-modules/pysmbc/default.nix
index 94a0767fd768..d4145b6b9adb 100644
--- a/pkgs/development/python-modules/pysmbc/default.nix
+++ b/pkgs/development/python-modules/pysmbc/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   samba,
   pkg-config,
+  stdenv, # for meta.broken
 }:
 
 buildPythonPackage rec {
@@ -30,5 +31,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/hamano/pysmbc";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ fab ];
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
index 22fbf6c7791e..1d91b2e83376 100644
--- a/pkgs/development/python-modules/pywebview/default.nix
+++ b/pkgs/development/python-modules/pywebview/default.nix
@@ -59,5 +59,7 @@ buildPythonPackage rec {
       binaryBytecode
       binaryNativeCode
     ];
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/development/python-modules/requirements-detector/default.nix b/pkgs/development/python-modules/requirements-detector/default.nix
index b9154cc1f299..68bba4848ef6 100644
--- a/pkgs/development/python-modules/requirements-detector/default.nix
+++ b/pkgs/development/python-modules/requirements-detector/default.nix
@@ -9,6 +9,7 @@
   semver,
   pytestCheckHook,
   pythonOlder,
+  stdenv, # for meta.broken
 }:
 
 buildPythonPackage rec {
@@ -53,5 +54,7 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "detect-requirements";
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
