From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscgoesbrrr: init at 2.1.20
Date: Mon, 20 Jul 2026 17:51:24 +0000
Message-ID: <501153.c5025392792@nixpkgs.nixlore.dev>
In-Reply-To: <501153@nixpkgs.nixlore.dev>
References: <501153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501153#issuecomment-5025392792
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we can skip the patch and use `substituteInPlace` instead. Additionally, I did some small optimizations like using `makeBinaryWrapper` and copying the Electron bundle recursively.
```
diff --git a/pkgs/by-name/os/oscgoesbrrr/10-hardcode-versions.patch b/pkgs/by-name/os/oscgoesbrrr/10-hardcode-versions.patch
deleted file mode 100644
index 90dea0155f87..000000000000
--- a/pkgs/by-name/os/oscgoesbrrr/10-hardcode-versions.patch
+++ /dev/null
@@ -1,51 +0,0 @@
-Author: lactose <mail@lactose.dev>
-
-Fix for hardcoded versions. Also fills in package version in package.json
-
-Index: OscGoesBrrr/.nvmrc
-===================================================================
---- OscGoesBrrr.orig/.nvmrc
-+++ OscGoesBrrr/.nvmrc
-@@ -1,1 +1,1 @@
--24.14.0
-+@NODE_VERSION@
-Index: OscGoesBrrr/package.json
-===================================================================
---- OscGoesBrrr.orig/package.json
-+++ OscGoesBrrr/package.json
-@@ -1,6 +1,6 @@
- {
-   "name": "OscGoesBrrr",
--  "version": "0.0.0-dev",
-+  "version": "@OGB_VERSION@",
-   "type": "module",
-   "description": "Haptics for VRChat",
-   "author": {
-@@ -19,7 +19,7 @@
-   "repository": "https://github.com/OscToys/OscGoesBrrr",
-   "license": "CC BY-NC-SA 4.0",
-   "engines": {
--    "node": "24.14.0"
-+    "node": "@NODE_VERSION@"
-   },
-   "devDependencies": {
-     "@emotion/cache": "^11.14.0",
-@@ -108,5 +108,5 @@
-   "optionalDependencies": {
-     "native-reg": "^1.1.1"
-   },
--  "packageManager": "pnpm@10.30.3"
-+  "packageManager": "pnpm@@PNPM_VERSION@"
- }
-Index: OscGoesBrr/pnpm-workspace.yaml
-===================================================================
---- OscGoesBrrr.orig/pnpm-workspace.yaml
-+++ OscGoesBrrr/pnpm-workspace.yaml
-@@ -1,5 +1,5 @@
- onlyBuiltDependencies:
-   - electron
- minimumReleaseAge: 10080
--useNodeVersion: 24.14.0
-+useNodeVersion: @NODE_VERSION@
- engineStrict: true
- 
diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
index 8dbd22803bd1..0723aed69bb9 100644
--- a/pkgs/by-name/os/oscgoesbrrr/package.nix
+++ b/pkgs/by-name/os/oscgoesbrrr/package.nix
@@ -1,18 +1,17 @@
 {
-  lib,
-  stdenv,
+  copyDesktopItems,
+  electron_41,
   fetchFromGitHub,
   fetchPnpmDeps,
-  copyDesktopItems,
-  makeDesktopItem,
-  makeWrapper,
-  replaceVars,
   iconConvTools,
+  lib,
+  makeDesktopItem,
+  makeBinaryWrapper,
+  nix-update-script,
   nodejs-slim_24,
   pnpmConfigHook,
   pnpm_10,
-  electron_41,
-  nix-update-script,
+  stdenv,
 }:
 let
   nodejs-slim = nodejs-slim_24;
@@ -30,14 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-aAA257kevw/dmfzKSyUk8VyClpZUvrEgAQsox3hjWgk=";
   };
 
-  patches = [
-    (replaceVars ./10-hardcode-versions.patch {
-      OGB_VERSION = finalAttrs.version;
-      NODE_VERSION = nodejs-slim.version;
-      PNPM_VERSION = pnpm.version;
-    })
-  ];
-
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -45,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs-slim
     pnpmConfigHook
     pnpm
-    makeWrapper
+    makeBinaryWrapper
     copyDesktopItems
     iconConvTools
   ];
@@ -53,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ electron ];
 
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
+    inherit (finalAttrs) pname version src postPatch;
     inherit pnpm;
     hash = "sha256-bUdHtHBDC/W1Gjp6By+5Q4d1+7THntLT7JszvbnP+HQ=";
     fetcherVersion = 3;
@@ -77,6 +68,13 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    # Skip pnpm runtime downloads
+    # Once upstream moves to pnpm 11, we may use its --no-runtime option instead (or pnpm_config_runtime=false)
+    substituteInPlace package.json pnpm-workspace.yaml \
+      --replace-fail "24.14.0" "${nodejs-slim.version}"
+  '';
+
   buildPhase = ''
     runHook preBuild
 
@@ -88,18 +86,15 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    # install electron bundle
-    mkdir -p $out/lib/OscGoesBrrr/app
-    cp app/main.bundle.js $out/lib/OscGoesBrrr/
-    cp app/preload.js app/*.html app/*.png app/*.ico $out/lib/OscGoesBrrr/app/
+    mkdir -p $out/lib/OscGoesBrrr
+    cp -r app $out/lib/OscGoesBrrr
+    mv $out/lib/OscGoesBrrr/app/main.bundle.js $out/lib/OscGoesBrrr
+
     echo '{"name":"OscGoesBrrr","version":"${finalAttrs.version}","type": "module","main":"main.bundle.js"}' \
       > $out/lib/OscGoesBrrr/package.json
 
-
-    # generate icons
     icoFileToHiColorTheme src/icons/ogb-logo.ico oscgoesbrrr $out
 
-    # create electron wrapper application
     mkdir -p $out/bin
     makeWrapper ${electron}/bin/electron $out/bin/OscGoesBrrr \
       --add-flags $out/lib/OscGoesBrrr

```
