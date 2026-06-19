From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] python3Packages.bqscales: cleanup, fix build
Date: Fri, 19 Jun 2026 02:56:57 +0000
Message-ID: <533165.patch.f60595559fcb@nixpkgs.nixlore.dev>
In-Reply-To: <533165@nixpkgs.nixlore.dev>
References: <533165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165/commits/f60595559fcb26405c54552379ec6deb98125705
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bqscales/default.nix       | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/bqscales/default.nix b/pkgs/development/python-modules/bqscales/default.nix
index cec0e68a5845..636ebd9f161a 100644
--- a/pkgs/development/python-modules/bqscales/default.nix
+++ b/pkgs/development/python-modules/bqscales/default.nix
@@ -2,12 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  python,
 
   # frontend
   nodejs,
   yarn-berry_3,
 
   # build-system
+  hatch,
   hatchling,
   hatch-build-scripts,
   hatch-jupyter-builder,
@@ -25,6 +27,7 @@ buildPythonPackage (finalAttrs: {
   pname = "bqscales";
   version = "0.3.7";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bqplot";
@@ -33,10 +36,6 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-AAKnOEwdycSlxJEK0qbFJp2Dpiw/rEIk7fUa3NTymqQ=";
   };
 
-  postPatch = ''
-    sed -i "/\"hatch\"/d" pyproject.toml
-  '';
-
   missingHashes = ./missing-hashes.json;
 
   yarnOfflineCache = yarn-berry_3.fetchYarnBerryDeps {
@@ -50,11 +49,22 @@ buildPythonPackage (finalAttrs: {
     yarn-berry_3
   ];
 
-  preBuild = ''
-    npm run build
-  '';
+  preBuild =
+    # `jupyter labextension build` looks up `@jupyterlab/core-meta` in `node_modules` and
+    # downloads it from npm when missing. Seed it with the core package definition shipped
+    # by our `jupyterlab`, which is what the upstream `@jupyter/builder` devDependency
+    # would provide.
+    ''
+      mkdir -p node_modules/@jupyterlab/core-meta
+      cp ${jupyterlab}/${python.sitePackages}/jupyterlab/staging/package.json \
+        node_modules/@jupyterlab/core-meta/core.package.json
+    ''
+    + ''
+      npm run build
+    '';
 
   build-system = [
+    hatch
     hatch-build-scripts
     hatch-jupyter-builder
     hatch-nodejs-version
