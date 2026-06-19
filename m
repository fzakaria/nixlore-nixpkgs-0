From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] python3Packages.jupyterlab: 4.5.10 -> 4.6.3
Date: Fri, 19 Jun 2026 02:56:51 +0000
Message-ID: <533165.patch.d63ab313eb88@nixpkgs.nixlore.dev>
In-Reply-To: <533165@nixpkgs.nixlore.dev>
References: <533165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165/commits/d63ab313eb88f1767774e20c8506e41504f37d83
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyterlab/jupyterlab/compare/v4.5.10...v4.6.3

Changelog:
https://github.com/jupyterlab/jupyterlab/blob/v4.6.3/CHANGELOG.md

Co-authored-by: Stefan Haan <stefan@kikeriki.at>
---
 .../python-modules/jupyterlab/default.nix     | 77 ++++++++++++++-----
 .../jupyterlab/missing-hashes.json            | 12 +++
 .../jupyterlab/seed-core-meta-hook.sh         | 26 +++++++
 3 files changed, 97 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/python-modules/jupyterlab/missing-hashes.json
 create mode 100644 pkgs/development/python-modules/jupyterlab/seed-core-meta-hook.sh

diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
index 936e2cb8474e..d9aab0affa3b 100644
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ b/pkgs/development/python-modules/jupyterlab/default.nix
@@ -2,10 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  nodejs,
+
+  # nativeBuildInputs
   yarn-berry_3,
+  nodejs,
+
+  # build-system
   hatch-jupyter-builder,
   hatchling,
+  jupyter-builder,
+
+  # dependencies
   async-lru,
   httpx,
   ipykernel,
@@ -16,14 +23,22 @@
   jupyterlab-server,
   notebook-shim,
   packaging,
-  setuptools,
+  tomli,
   tornado,
   traitlets,
+
+  # tests
+  pytest-jupyter,
+  pytestCheckHook,
+  versionCheckHook,
 }:
 
+let
+  yarn-berry = yarn-berry_3;
+in
 buildPythonPackage (finalAttrs: {
   pname = "jupyterlab";
-  version = "4.5.10";
+  version = "4.6.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,45 +46,48 @@ buildPythonPackage (finalAttrs: {
     owner = "jupyterlab";
     repo = "jupyterlab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MEAZNahss5NpHJmYVFCTRvcdSq2Rx4xP6p8k5zeWyCg=";
+    hash = "sha256-s4HXEF24GEx+bSw86Lq0WFgdjjzSINHUFKpCSRKgs/I=";
   };
 
   nativeBuildInputs = [
     nodejs
-    yarn-berry_3.yarnBerryConfigHook
+    yarn-berry.yarnBerryConfigHook
+  ];
+
+  build-system = [
+    hatch-jupyter-builder
+    hatchling
+    jupyter-builder
   ];
 
   preConfigure = ''
     pushd jupyterlab/staging
   '';
 
-  offlineCache = yarn-berry_3.fetchYarnBerryDeps {
-    inherit (finalAttrs) src;
+  missingHashes = ./missing-hashes.json;
+  offlineCache = yarn-berry.fetchYarnBerryDeps {
+    inherit (finalAttrs) src missingHashes;
     sourceRoot = "${finalAttrs.src.name}/jupyterlab/staging";
-    hash = "sha256-i0ZoLjUt0w/C62XzoN4wp6l7m3M8Nz/VfyDFIRYSSE0=";
+    hash = "sha256-yeA3YlL7qS2xS3Z3bcXffNkbRkkoUdRDYmnYpmAD+uI=";
   };
 
   preBuild = ''
     popd
   '';
 
-  build-system = [
-    hatch-jupyter-builder
-    hatchling
-  ];
-
   dependencies = [
     async-lru
     httpx
     ipykernel
     jinja2
+    jupyter-builder
     jupyter-core
     jupyter-lsp
     jupyter-server
     jupyterlab-server
     notebook-shim
     packaging
-    setuptools
+    tomli
     tornado
     traitlets
   ];
@@ -80,16 +98,39 @@ buildPythonPackage (finalAttrs: {
     "${placeholder "out"}/share/jupyter/lab"
   ];
 
-  # Depends on npm
-  doCheck = false;
+  # Ship a setup hook that seeds jupyter-builder's core-meta cache for any downstream JupyterLab
+  # extension build (see the hook for details).
+  postInstall = ''
+    mkdir -p "$out/nix-support"
+
+    substitute \
+      ${./seed-core-meta-hook.sh} \
+      "$out/nix-support/setup-hook" \
+      --subst-var out
+  '';
 
   pythonImportsCheck = [ "jupyterlab" ];
 
+  nativeCheckInputs = [
+    pytest-jupyter
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  disabledTests = [
+    # Hang forever
+    "TestExtension"
+
+    # tornado.httpclient.HTTPClientError: HTTP 500: Internal Server Error
+    "TestBuildAPI"
+  ];
+
   meta = {
-    changelog = "https://github.com/jupyterlab/jupyterlab/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Jupyter lab environment notebook server extension";
-    license = lib.licenses.bsd3;
     homepage = "https://jupyter.org/";
+    downloadPage = "https://github.com/jupyterlab/jupyterlab";
+    changelog = "https://github.com/jupyterlab/jupyterlab/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
     teams = [ lib.teams.jupyter ];
     mainProgram = "jupyter-lab";
   };
diff --git a/pkgs/development/python-modules/jupyterlab/missing-hashes.json b/pkgs/development/python-modules/jupyterlab/missing-hashes.json
new file mode 100644
index 000000000000..cf8aa55e2602
--- /dev/null
+++ b/pkgs/development/python-modules/jupyterlab/missing-hashes.json
@@ -0,0 +1,12 @@
+{
+  "@rspack/binding-darwin-arm64@npm:2.0.2": "13d0f6a236d4ee05b1eae66e3860b234fe6df32af516a39faf14bce01f49dfcb5146cb72850f8b1e21865ec69d2ba1151a31510641e52d5fc9cf2f1bb735315d",
+  "@rspack/binding-darwin-x64@npm:2.0.2": "8330c57d6e210aed69a7a5f02cb42e8460bb943a0c378cf24b93822455a5512afa8832d629b29831f247a4e50883898e10398e205cf4107c6a507a73937aec9f",
+  "@rspack/binding-linux-arm64-gnu@npm:2.0.2": "4f9f307b0d4b327b49f11701fc30a4d124f37f96c92f386de2a69efc2175cbd03f2f88c86b3e080fac2073bf76692649867e9c270d93e6a9b75b0770ebeef0cb",
+  "@rspack/binding-linux-arm64-musl@npm:2.0.2": "83eaff42d9eca1304999a9fb4bdc37b3b43b3bb7d777ee1dd54af67aa1ea034cccb296f7c824ba348fc12e96afc3e46c3a219d6b95f1e6fc49dde9b74cc6505d",
+  "@rspack/binding-linux-x64-gnu@npm:2.0.2": "d207afa503dc34c7bf90c6ab887377dc0ba30ee93af542af4de3948ff78679fcfe7c7c1c7dcac2a75557cfabe9409521f59760189eb70375746f80cbfe9e047f",
+  "@rspack/binding-linux-x64-musl@npm:2.0.2": "2ecc1b5961cde788e2bc3a9d752a0327123388ca92f1bfeefc916e9b89502c9f334edcbec1bffa529dbd57893341aa3acb67483d530373a90da136e3600ee163",
+  "@rspack/binding-wasm32-wasi@npm:2.0.2": "e969c1fab73f1e2a7b0f635d8c155dcd5d79e97ee21e47fd1e8e498da5cb5131d2a7e3bc960016afbb500688961c3f573d93a0b44578be1a67f0680b51ea612a",
+  "@rspack/binding-win32-arm64-msvc@npm:2.0.2": "9ea9439581e2630e235eb2429054c8bbf676cb28a11b440cc67da0211731a44d9150d7839e47fdea6d718935ae00a3b1d5070b33d244f04bec4025524d34ef04",
+  "@rspack/binding-win32-ia32-msvc@npm:2.0.2": "80a54c2b82e10b019d6fefbfa0a2b1493f18d5a62be86ef123b68099873df80f6ae6eeac33b797dab27cc436e52b61eaab14f9ba524055c0cd3045b1c8316c1d",
+  "@rspack/binding-win32-x64-msvc@npm:2.0.2": "88fe62c5c0093bde541019a3b72f0e6bce9c1026cbb9121bd5c0017b7d3ab89fa8a950a17fcd3317c4968ffe5ddabcd2a603ea15ae9fd2e55842cd90a3d43c6e"
+}
diff --git a/pkgs/development/python-modules/jupyterlab/seed-core-meta-hook.sh b/pkgs/development/python-modules/jupyterlab/seed-core-meta-hook.sh
new file mode 100644
index 000000000000..025a47f5d444
--- /dev/null
+++ b/pkgs/development/python-modules/jupyterlab/seed-core-meta-hook.sh
@@ -0,0 +1,26 @@
+# `jupyter labextension build` (jupyter-builder) needs @jupyterlab/core-meta's
+# core.package.json. Extensions whose lockfile pins an @jupyterlab/builder older
+# than 4.6 do not get it in their node_modules, and jupyter-builder then
+# downloads it from npm/GitHub, which fails in the sandbox.
+#
+# jupyter-builder looks for node_modules/@jupyterlab/core-meta/core.package.json
+# walking up from the extension directory, so seeding $NIX_BUILD_TOP covers every
+# extension regardless of its source layout or of the version it requests. The
+# file it would otherwise download is JupyterLab's own staging/package.json.
+#
+# Registered in both postConfigureHooks and preBuildHooks: yarnBerryConfigHook
+# only makes $HOME writable in postConfigure, and some extensions (e.g. bqscales)
+# run the labextension build from their own preBuild attribute, which fires
+# before preBuildHooks. Seeding in both phases covers every case; the copy is
+# idempotent.
+seedJupyterlabBuilderCoreMeta() {
+    local coreMetaDir="${NIX_BUILD_TOP:-}/node_modules/@jupyterlab/core-meta"
+    if [ -z "${NIX_BUILD_TOP:-}" ] || ! mkdir -p "$coreMetaDir" 2>/dev/null; then
+        return 0
+    fi
+    cp -f @out@/lib/python*/site-packages/jupyterlab/staging/package.json \
+        "$coreMetaDir/core.package.json" 2>/dev/null || true
+}
+
+postConfigureHooks+=(seedJupyterlabBuilderCoreMeta)
+preBuildHooks+=(seedJupyterlabBuilderCoreMeta)
