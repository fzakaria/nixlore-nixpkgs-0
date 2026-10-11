From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.line-profiler: 5.0.0 -> 5.0.2
Date: Sun, 11 Oct 2026 12:58:56 +0000
Message-ID: <572803.patch.0cc5551c4ca0@nixpkgs.nixlore.dev>
In-Reply-To: <572803@nixpkgs.nixlore.dev>
References: <572803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572803/commits/0cc5551c4ca077299f497658ab354e6ee9d491f3
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/line-profiler/default.nix  | 39 ++++++++++++-------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/line-profiler/default.nix b/pkgs/development/python-modules/line-profiler/default.nix
index 6b04151f1eb1..7ca47ca59739 100644
--- a/pkgs/development/python-modules/line-profiler/default.nix
+++ b/pkgs/development/python-modules/line-profiler/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   cython,
   isPyPy,
   ipython,
@@ -11,17 +11,18 @@
   ubelt,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "line-profiler";
-  version = "5.0.0";
+  version = "5.0.2";
   format = "setuptools";
 
   disabled = isPyPy;
 
-  src = fetchPypi {
-    pname = "line_profiler";
-    inherit version;
-    hash = "sha256-qA8K+wW6DSddnd3F/5fqtjdHEWf/Pmbcx9E1dVBZOYw=";
+  src = fetchFromGitHub {
+    owner = "pyutils";
+    repo = "line_profiler";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GWByg1TxFWmLm6hDjaMk2kJE6VgX1kxoVT4OH3XA0GI=";
   };
 
   nativeBuildInputs = [
@@ -30,18 +31,20 @@ buildPythonPackage rec {
     scikit-build
   ];
 
-  optional-dependencies = {
-    ipython = [ ipython ];
-  };
-
   nativeCheckInputs = [
     pytestCheckHook
     ubelt
-  ]
-  ++ optional-dependencies.ipython;
+    ipython
+  ];
 
   dontUseCmakeConfigure = true;
 
+  # Remove, as it breaks some tests
+  postPatch = ''
+    substituteInPlace tests/test_explicit_profile.py \
+      --replace-fail "env['PYTHONPATH'] = os.getcwd()" ""
+  '';
+
   preBuild = ''
     rm -f _line_profiler.c
   '';
@@ -51,13 +54,19 @@ buildPythonPackage rec {
     export PATH=$out/bin:$PATH
   '';
 
+  # Disabled because files are not shipped via pypi and it tries installing a subpackage via pip
+  disabledTests = [
+    "test_recover_cython_source"
+    "test_profile_cython_source"
+  ];
+
   pythonImportsCheck = [ "line_profiler" ];
 
   meta = {
     description = "Line-by-line profiler";
     mainProgram = "kernprof";
     homepage = "https://github.com/pyutils/line_profiler";
-    changelog = "https://github.com/pyutils/line_profiler/blob/v${version}/CHANGELOG.rst";
+    changelog = "https://github.com/pyutils/line_profiler/blob/v${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
   };
-}
+})
