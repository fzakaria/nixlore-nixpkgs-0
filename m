From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.bqscales: cleanup
Date: Sun, 16 Aug 2026 21:18:57 +0000
Message-ID: <553444.patch.d7aafb2d0b0e@nixpkgs.nixlore.dev>
In-Reply-To: <553444@nixpkgs.nixlore.dev>
References: <553444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553444/commits/d7aafb2d0b0eeec8233588962aba10321ce48c8a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bqscales/default.nix       | 23 +++++--------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/bqscales/default.nix b/pkgs/development/python-modules/bqscales/default.nix
index 636ebd9f161a..26acff9b8c84 100644
--- a/pkgs/development/python-modules/bqscales/default.nix
+++ b/pkgs/development/python-modules/bqscales/default.nix
@@ -2,9 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  python,
 
-  # frontend
+  # nativeBuildInputs
   nodejs,
   yarn-berry_3,
 
@@ -45,23 +44,13 @@ buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [
     nodejs
-    yarn-berry_3.yarnBerryConfigHook
     yarn-berry_3
+    yarn-berry_3.yarnBerryConfigHook
   ];
 
-  preBuild =
-    # `jupyter labextension build` looks up `@jupyterlab/core-meta` in `node_modules` and
-    # downloads it from npm when missing. Seed it with the core package definition shipped
-    # by our `jupyterlab`, which is what the upstream `@jupyter/builder` devDependency
-    # would provide.
-    ''
-      mkdir -p node_modules/@jupyterlab/core-meta
-      cp ${jupyterlab}/${python.sitePackages}/jupyterlab/staging/package.json \
-        node_modules/@jupyterlab/core-meta/core.package.json
-    ''
-    + ''
-      npm run build
-    '';
+  preBuild = ''
+    npm run build
+  '';
 
   build-system = [
     hatch
@@ -81,7 +70,7 @@ buildPythonPackage (finalAttrs: {
 
   env.SKIP_JUPYTER_BUILDER = 1;
 
-  # no tests in PyPI dist
+  # no python tests
   doCheck = false;
 
   pythonImportsCheck = [ "bqscales" ];
