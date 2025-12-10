From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lief: make Python and Rust bindings optional
Date: Wed, 10 Dec 2025 10:37:45 +0000
Message-ID: <469554.patch.3d9dec3201b6@nixpkgs.nixlore.dev>
In-Reply-To: <469554@nixpkgs.nixlore.dev>
References: <469554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469554/commits/3d9dec3201b607e3b314747cde03c275f530def2
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lief/package.nix | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/lief/package.nix b/pkgs/by-name/li/lief/package.nix
index 656ee6d1de17..bd1ec42d588e 100644
--- a/pkgs/by-name/li/lief/package.nix
+++ b/pkgs/by-name/li/lief/package.nix
@@ -8,6 +8,8 @@
   nix-update-script,
   testers,
   validatePkgConfig,
+  withPython ? true,
+  withRust ? true,
 }:
 
 let
@@ -32,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
     "dev"
+  ]
+  ++ lib.optionals withPython [
     "py"
   ];
 
@@ -43,29 +47,32 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Not in propagatedBuildInputs because only the $py output needs it; $out is
   # just the library itself (e.g. C/C++ headers).
-  buildInputs = with python3.pkgs; [
-    python
-    build
-    pathspec
-    pip
-    pydantic
-    scikit-build-core
-  ];
+  buildInputs =
+    with python3.pkgs;
+    lib.optionals withPython [
+      python
+      build
+      pathspec
+      pip
+      pydantic
+      scikit-build-core
+    ];
 
   cmakeFlags = [
-    (lib.cmakeBool "LIEF_PYTHON_API" true)
+    (lib.cmakeBool "LIEF_PYTHON_API" withPython)
+    (lib.cmakeBool "LIEF_RUST_API" withRust)
     (lib.cmakeBool "LIEF_EXAMPLES" false)
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeFeature "Python_EXECUTABLE" pyEnv.interpreter)
   ];
 
-  postBuild = ''
+  postBuild = lib.optionalString withPython ''
     pushd ../api/python
     ${pyEnv.interpreter} -m build --no-isolation --wheel --skip-dependency-check --config-setting=--parallel=$NIX_BUILD_CORES
     popd
   '';
 
-  postInstall = ''
+  postInstall = lib.optionalString withPython ''
     pushd ../api/python
     ${pyEnv.interpreter} -m pip install --prefix $py dist/*.whl
     popd
