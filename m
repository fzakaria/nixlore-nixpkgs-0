From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: 3.22.0 -> 3.29.0
Date: Sun, 27 Sep 2026 11:43:41 +0000
Message-ID: <567449.patch.ecab9e509637@nixpkgs.nixlore.dev>
In-Reply-To: <567449@nixpkgs.nixlore.dev>
References: <567449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567449/commits/ecab9e509637ded3c654dd6bf36c409f2d077b27
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/package.nix | 64 +++++++++++++++---------------
 1 file changed, 31 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 9c4b2adc84fb..00462005c662 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -9,68 +9,65 @@
   nix-update-script,
 
   # frontend
-  fetchYarnDeps,
+  pnpm_11,
+  fetchPnpmDeps,
+  pnpmConfigHook,
   dart-sass,
   nodejs,
-  fixup-yarn-lock,
   stdenv,
-  yarn,
   writableTmpDirAsHomeHook,
 }:
 
 let
-  version = "3.22.0";
+  pnpm = pnpm_11;
+
+  version = "3.29.0";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     tag = "v${version}";
-    hash = "sha256-3jDKcDHiA+7ePJGEyGhBSZrhkFQYHrak+AiOHoMv2qE=";
+    hash = "sha256-lp+lLv0D2K3v64tVudkleLBfazv2f2ylXyRQsh7OdMY=";
   };
 
-  frontend = stdenv.mkDerivation {
+  frontend = stdenv.mkDerivation (finalAttrs: {
     name = "mealie-frontend";
-    inherit version;
-    src = "${src}/frontend";
+    inherit version src;
+    sourceRoot = "${src.name}/frontend";
 
     __structuredAttrs = true;
 
-    yarnOfflineCache = fetchYarnDeps {
-      yarnLock = "${src}/frontend/yarn.lock";
-      hash = "sha256-S0i7FGD6be/MIBZRDlEb65tzVUuMPLkg9rL71lkrmms=";
-    };
-
     nativeBuildInputs = [
-      fixup-yarn-lock
       nodejs
-      (yarn.override { inherit nodejs; })
+      pnpm
+      pnpmConfigHook
       writableTmpDirAsHomeHook
       dart-sass
     ];
 
+    pnpmDeps = fetchPnpmDeps {
+      pname = "mealie-frontend";
+      inherit pnpm;
+      inherit (finalAttrs) version src;
+      fetcherVersion = 4;
+      hash = "sha256-y5w6hI6T+QOxmy65rN44/0H18eqmoNXhUE1NL7NtpqY=";
+    };
+
     env = {
       NUXT_TELEMETRY_DISABLED = 1;
     };
 
-    configurePhase = ''
-      runHook preConfigure
-
+    preConfigure = ''
       sed -i 's+"@nuxt/fonts",+// NUXT FONTS DISABLED+g' nuxt.config.ts
+    '';
 
-      yarn config --offline set yarn-offline-mirror "$yarnOfflineCache"
-      fixup-yarn-lock yarn.lock
-      yarn install --offline --frozen-lockfile --no-progress --non-interactive --ignore-scripts
-      patchShebangs node_modules
+    buildPhase = ''
+      runHook preBuild
 
       substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
         --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["dart-sass"];'
 
-      runHook postConfigure
-    '';
+      pnpm generate
 
-    buildPhase = ''
-      runHook preBuild
-
-      yarn --offline generate
       runHook postBuild
     '';
 
@@ -88,7 +85,7 @@ let
         esch
       ];
     };
-  };
+  });
 
   python = python3;
   pythonpkgs = python.pkgs;
@@ -162,7 +159,7 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
     rm -rf dev # Do not need dev scripts & code
 
     substituteInPlace pyproject.toml \
-     --replace-fail '"setuptools==83.0.0"' '"setuptools"'
+     --replace-fail '"setuptools==84.0.0"' '"setuptools"'
 
     substituteInPlace mealie/__init__.py \
       --replace-fail '__version__ = ' '__version__ = "v${version}" #'
@@ -193,6 +190,7 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = with pythonpkgs; [
     pytestCheckHook
     pytest-asyncio
+    httpx2
   ];
 
   # Needed for tests
@@ -200,9 +198,9 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
     export NLTK_DATA=${nltk-data.averaged-perceptron-tagger-eng}
   '';
 
-  disabledTests = [
-    # pydantic_core._pydantic_core.ValidationError: 1 validation error
-    "test_pg_connection_url_encode_password"
+  disabledTestPaths = [
+    # requires unpackaged `pydantic2ts`
+    "tests/unit_tests/test_code_generation.py"
   ];
 
   passthru = {
