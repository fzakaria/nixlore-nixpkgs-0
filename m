From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pybind11: attemps to fix circular dependencies
Date: Sat, 04 Oct 2025 14:55:18 +0000
Message-ID: <448553.patch.d0beeb9351b5@nixpkgs.nixlore.dev>
In-Reply-To: <448553@nixpkgs.nixlore.dev>
References: <448553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448553/commits/d0beeb9351b5c0804150c44b12b50a145a09ee17
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybind11/default.nix | 4 ++--
 pkgs/top-level/python-packages.nix                   | 3 +++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index e91dd6d794d0..8c69858df54e 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -15,7 +15,7 @@
   pytestCheckHook,
   libxcrypt,
   makeSetupHook,
-  scikit-build-core,
+  scikit-build-core-no-test,
 }:
 let
   setupHook = makeSetupHook {
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     cmake
     ninja
     setuptools
-    scikit-build-core
+    scikit-build-core-no-test
   ];
 
   buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e3aefcf48cf..e50f2d8fa058 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16423,6 +16423,9 @@ self: super: with self; {
   scikit-build = callPackage ../development/python-modules/scikit-build { };
 
   scikit-build-core = callPackage ../development/python-modules/scikit-build-core { };
+  scikit-build-core-no-test =
+    (callPackage ../development/python-modules/scikit-build-core { pybind11 = null; }).overrideAttrs
+      (finalAttrs: previousAttrs: { doTest = false; });
 
   scikit-fmm = callPackage ../development/python-modules/scikit-fmm { };
 
