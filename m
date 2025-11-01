From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.ndcurves: make standalone optional
Date: Sat, 01 Nov 2025 13:27:10 +0000
Message-ID: <457543.patch.cf32a6f3742e@nixpkgs.nixlore.dev>
In-Reply-To: <457543@nixpkgs.nixlore.dev>
References: <457543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457543/commits/cf32a6f3742eb4954e008f6b89ab78d523be6d36
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ndcurves/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ndcurves/default.nix b/pkgs/development/python-modules/ndcurves/default.nix
index 885cfa64a024..f04d1a110815 100644
--- a/pkgs/development/python-modules/ndcurves/default.nix
+++ b/pkgs/development/python-modules/ndcurves/default.nix
@@ -9,13 +9,15 @@
   boost,
   pinocchio,
   python,
+
+  buildStandalone ? true,
 }:
 toPythonModule (
   ndcurves.overrideAttrs (super: {
     pname = "py-${super.pname}";
     cmakeFlags = super.cmakeFlags ++ [
       (lib.cmakeBool "BUILD_PYTHON_INTERFACE" true)
-      (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" true)
+      (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" buildStandalone)
     ];
     # those are used by CMake at configure/build time
     nativeBuildInputs = super.nativeBuildInputs ++ [
@@ -24,12 +26,14 @@ toPythonModule (
     propagatedBuildInputs = [
       boost
       pinocchio
-      ndcurves
     ]
-    ++ super.propagatedBuildInputs;
+    ++ super.propagatedBuildInputs
+    ++ lib.optional buildStandalone ndcurves;
+
     nativeCheckInputs = [
       pythonImportsCheckHook
     ];
+
     pythonImportsCheck = [
       "ndcurves"
     ];
