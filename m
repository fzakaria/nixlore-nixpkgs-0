From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ducc0: 0.41.0 -> 0.42.0
Date: Thu, 22 Oct 2026 23:32:40 +0000
Message-ID: <577569.patch.24cd70371c6f@nixpkgs.nixlore.dev>
In-Reply-To: <577569@nixpkgs.nixlore.dev>
References: <577569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577569/commits/24cd70371c6ff1cf9900f9cbef2a4e911c9a8f25
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.mpcdf.mpg.de/mtr/ducc/-/blob/ducc0_0_42_0/ChangeLog?ref_type=tags
Diff: https://gitlab.mpcdf.mpg.de/mtr/ducc/-/compare/ducc0_0_41_0...ducc0_0_42_0
---
 .../python-modules/ducc0/default.nix          | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
index 2b725f682efd..88ea952ccb17 100644
--- a/pkgs/development/python-modules/ducc0/default.nix
+++ b/pkgs/development/python-modules/ducc0/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitLab,
 
@@ -12,6 +13,7 @@
 
   # dependencies
   numpy,
+  llvmPackages,
 
   # tests
   pytest-xdist,
@@ -21,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ducc0";
-  version = "0.41.0";
+  version = "0.42.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -29,16 +31,21 @@ buildPythonPackage (finalAttrs: {
     owner = "mtr";
     repo = "ducc";
     tag = "ducc0_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-OeTTrIcvY9bhnctc6h1xUdSriQN4RNy3vjxWKKlT0ew=";
+    hash = "sha256-y7YeaSF4fb++26lPNGTdZ6XMgGQnwy0pu1wSAmc/y3s=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail '"pybind11>=2.13.6", ' ""
+    substituteInPlace pyproject.toml --replace-fail '"pybind11>=2.13.6",' ""
   '';
 
   env = {
     DUCC0_USE_NANOBIND = "";
-    DUCC0_OPTIMIZATION = "portable";
+    # multiarch compilation is only supported on x86_64
+    DUCC0_OPTIMIZATION =
+      if stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isLinux then
+        "multiarch-strip"
+      else
+        "portable";
   };
 
   build-system = [
@@ -51,6 +58,10 @@ buildPythonPackage (finalAttrs: {
   dontUseCmakeConfigure = true;
   dependencies = [ numpy ];
 
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [
+    llvmPackages.llvm
+  ];
+
   nativeCheckInputs = [
     pytest-xdist
     pytestCheckHook
