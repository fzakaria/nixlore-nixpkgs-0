From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wasmtime: 44.0.0 -> 45.0.0
Date: Tue, 16 Jun 2026 11:35:50 +0000
Message-ID: <532290.patch.61579709f99b@nixpkgs.nixlore.dev>
In-Reply-To: <532290@nixpkgs.nixlore.dev>
References: <532290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532290/commits/61579709f99b96cae1973f028c803a04e00f3737
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1497f748130ee3c92a3d091ef4cd771cc7fcd236)
---
 .../python-modules/wasmtime/default.nix       | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/wasmtime/default.nix b/pkgs/development/python-modules/wasmtime/default.nix
index 5153d709f86e..dd3a0227db1e 100644
--- a/pkgs/development/python-modules/wasmtime/default.nix
+++ b/pkgs/development/python-modules/wasmtime/default.nix
@@ -18,14 +18,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "wasmtime";
-  version = "44.0.0";
+  version = "45.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wasmtime-py";
     tag = finalAttrs.version;
-    hash = "sha256-7K0j4jMsRB7/wNIj0pXxFTy0y7aN37wgCD1XKM92Ayw=";
+    hash = "sha256-XlAWPJB34uE+hbEMGZ46Ll6kXP+/lZ2amTKdjslGrP4=";
   };
 
   postPatch = ''
@@ -33,8 +33,9 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "setuptools-git-versioning>=2.0,<3" "setuptools-git-versioning" \
       --replace-fail 'build-backend = "backend"' 'build-backend = "setuptools.build_meta"'
 
-    substituteInPlace ci/cbindgen.py \
-      --replace-fail "'-D__builtin_va_list=int'," "'-D__builtin_va_list=int', '-Dnullptr_t=void*',"
+    # `wasmtime/_{extern,types,value}.py` erroneously report unreachable statements
+    substituteInPlace mypy.ini \
+      --replace-fail "warn_unreachable = True" "warn_unreachable = False"
 
     # Don't run mypy via pytest-mypy (type checking breaks easily)
     substituteInPlace pytest.ini \
@@ -66,15 +67,17 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  disabledTestPaths = [
-    "ci/cbindgen.py"
-  ];
-
   pythonImportsCheck = [ "wasmtime" ];
 
   preCheck = ''
     # cbindgen.py checks bindings against C headers during test collection.
     ln -s ${lib.getDev pkgs.wasmtime}/include wasmtime/include
+
+    # hardening options interfere with pycparser's CC call
+    export NIX_HARDENING_ENABLE=""
+
+    # $out is first in path which causes "import file mismatch"
+    export PYTHONPATH="$PWD:$PYTHONPATH"
   '';
 
   meta = {
