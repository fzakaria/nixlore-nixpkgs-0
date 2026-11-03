From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] meson: add minimal variant
Date: Tue, 03 Nov 2026 16:16:46 +0000
Message-ID: <582736.patch.a5b6c452129d@nixpkgs.nixlore.dev>
In-Reply-To: <582736@nixpkgs.nixlore.dev>
References: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736/commits/a5b6c452129d6aeb09d4ce6dae0f7b4bbd415c19
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 33 ++++++++++++++++++++-----------
 pkgs/top-level/all-packages.nix   |  4 ++++
 2 files changed, 26 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index e597ee85b22c..0f0764c66db2 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -9,13 +9,20 @@
   ninjaMinimal,
   pkg-config,
   python3,
+  python3MinimalForMeson,
   replaceVars,
   writableTmpDirAsHomeHook,
   writeShellScriptBin,
   zlib,
+
+  minimal ? false,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+let
+  python3' = if minimal then python3MinimalForMeson else python3;
+in
+
+python3'.pkgs.buildPythonApplication (finalAttrs: {
   pname = "meson";
   version = "1.12.1";
   pyproject = true;
@@ -71,7 +78,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   postPatch =
-    if python3.isPyPy then
+    if python3'.isPyPy then
       ''
         substituteInPlace mesonbuild/modules/python.py \
           --replace-fail "PythonExternalProgram('python3', mesonlib.python_command" \
@@ -87,14 +94,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     else
       null;
 
-  build-system = [ python3.pkgs.setuptools ];
+  build-system = [ python3'.pkgs.setuptools ];
 
   nativeBuildInputs = [ installShellFiles ];
 
   optional-dependencies = {
-    ninja = [ python3.pkgs.ninja ];
-    progress = [ python3.pkgs.tqdm ];
-    typing = [ python3.pkgs.mypy ];
+    ninja = [ python3'.pkgs.ninja ];
+    progress = [ python3'.pkgs.tqdm ];
+    typing = [ python3'.pkgs.mypy ];
   };
 
   nativeCheckInputs = [
@@ -102,7 +109,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pkg-config
     writableTmpDirAsHomeHook
   ]
-  ++ lib.optionals python3.isPyPy [
+  ++ lib.optionals python3'.isPyPy [
     # Several tests hardcode python3.
     (writeShellScriptBin "python3" ''exec pypy3 "$@"'')
   ];
@@ -148,6 +155,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
         # being allowed by the package definition)
         "test cases/common/282 -D_FORTIFY_SOURCE=2 and -O0"
       ]
+      ++ lib.optionals minimal [
+        # tries to decompress a tar.xz archive, but python3Minimal does not support xz
+        "test cases/common/153 wrap file should not failed"
+      ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # requires llvmPackages.openmp, creating cyclic dependency
         "test cases/common/184 openmp"
@@ -156,7 +167,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
         # pch doesn't work quite right on FreeBSD, I think
         "test cases/common/13 pch"
       ]
-      ++ lib.optionals python3.isPyPy [
+      ++ lib.optionals python3'.isPyPy [
         # fails for unknown reason
         "test cases/python/4 custom target depends extmodule"
         # we patch the path to the binary...
@@ -164,7 +175,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       ]
     ))
     ++ [
-      "${if python3.isPyPy then python3.interpreter else "python"} ./run_project_tests.py"
+      "${if python3'.isPyPy then python3'.interpreter else "python"} ./run_project_tests.py"
       "runHook postCheck"
     ]
   );
@@ -187,7 +198,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     rm $out/nix-support/propagated-build-inputs
 
     substituteInPlace "$out/share/bash-completion/completions/meson" \
-      --replace-fail "python3 -c " "${python3.interpreter} -c "
+      --replace-fail "python3 -c " "${python3'.interpreter} -c "
   '';
 
   setupHook = ./setup-hook.sh;
@@ -208,7 +219,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     '';
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ qyliss ];
-    inherit (python3.meta) platforms;
+    inherit (python3'.meta) platforms;
   };
 })
 # TODO: a more Nixpkgs-tailoired test suite
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7016b8da89ae..edbc21f3f317 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1571,6 +1571,10 @@ with pkgs;
 
   kaggle = with python3Packages; toPythonApplication kaggle;
 
+  mesonMinimal = meson.override {
+    minimal = true;
+  };
+
   # while building documentation meson may want to run binaries for host
   # which needs an emulator
   # example of an error which this fixes
