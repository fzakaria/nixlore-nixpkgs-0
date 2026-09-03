From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.llvmlite: 0.48.0 -> 0.49.0
Date: Thu, 03 Sep 2026 10:11:24 +0000
Message-ID: <559477.patch.08cd962689d2@nixpkgs.nixlore.dev>
In-Reply-To: <559477@nixpkgs.nixlore.dev>
References: <559477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559477/commits/08cd962689d29dea6acc241d7b09054ad864813b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numba/llvmlite/compare/v0.48.0...v0.49.0

Changelog: https://github.com/numba/llvmlite/blob/v0.49.0/CHANGE_LOG
---
 .../python-modules/llvmlite/default.nix       | 43 +++++++++++--------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/llvmlite/default.nix b/pkgs/development/python-modules/llvmlite/default.nix
index cf6f99de27c4..e7c1181839d7 100644
--- a/pkgs/development/python-modules/llvmlite/default.nix
+++ b/pkgs/development/python-modules/llvmlite/default.nix
@@ -4,13 +4,14 @@
   buildPythonPackage,
   isPyPy,
 
-  setuptools,
-
+  # build-system
   cmake,
   ninja,
+  setuptools,
 
-  llvm_22,
+  # buildInputs
   libxml2,
+  llvm_22,
 
   # tests
   pytestCheckHook,
@@ -22,47 +23,53 @@ let
   llvm = llvm_22;
 in
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "llvmlite";
-  version = "0.48.0";
+  version = "0.49.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   disabled = isPyPy;
 
   src = fetchFromGitHub {
     owner = "numba";
     repo = "llvmlite";
-    tag = "v${version}";
-    hash = "sha256-qFly3Thx0jkCHy6r8+VWuGROUj910oHBEQFMZlAX1aw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AUte9llrcPl2z4ipkZ3PGeryDveZ9vj5oaBQtzGaT+w=";
   };
 
-  build-system = [ setuptools ];
-
-  nativeBuildInputs = [
+  build-system = [
     cmake
     ninja
+    setuptools
   ];
+  dontUseCmakeConfigure = true;
 
-  buildInputs = [ llvm ] ++ lib.optionals withStaticLLVM [ libxml2.dev ];
+  buildInputs = [
+    llvm
+  ]
+  ++ lib.optionals withStaticLLVM [ libxml2.dev ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  env.LLVMLITE_SHARED = !withStaticLLVM;
 
-  dontUseCmakeConfigure = true;
+  pythonImportsCheck = [ "llvmlite" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   # https://github.com/NixOS/nixpkgs/issues/255262
   preCheck = ''
     cd $out
   '';
 
-  env.LLVMLITE_SHARED = !withStaticLLVM;
-
   passthru = lib.optionalAttrs (!withStaticLLVM) { inherit llvm; };
 
   meta = {
-    changelog = "https://github.com/numba/llvmlite/blob/v${version}/CHANGE_LOG";
     description = "Lightweight LLVM python binding for writing JIT compilers";
+    homepage = "https://llvmlite.pydata.org/";
     downloadPage = "https://github.com/numba/llvmlite";
-    homepage = "http://llvmlite.pydata.org/";
+    changelog = "https://github.com/numba/llvmlite/blob/${finalAttrs.src.tag}/CHANGE_LOG";
     license = lib.licenses.bsd2;
   };
-}
+})
