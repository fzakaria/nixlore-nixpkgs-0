From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] opencloud: merge subpackages into single package.nix
Date: Fri, 21 Aug 2026 10:22:29 +0000
Message-ID: <555011.patch.bb5aad922232@nixpkgs.nixlore.dev>
In-Reply-To: <555011@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011/commits/bb5aad922232b8a9789e3c63d145b71d8b6cb2a2
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud/idp-web.nix |  59 ------------
 pkgs/by-name/op/opencloud/package.nix | 127 +++++++++++++++++++++++---
 pkgs/by-name/op/opencloud/web.nix     |  61 -------------
 3 files changed, 116 insertions(+), 131 deletions(-)
 delete mode 100644 pkgs/by-name/op/opencloud/idp-web.nix
 delete mode 100644 pkgs/by-name/op/opencloud/web.nix

diff --git a/pkgs/by-name/op/opencloud/idp-web.nix b/pkgs/by-name/op/opencloud/idp-web.nix
deleted file mode 100644
index d2dd3553de39..000000000000
--- a/pkgs/by-name/op/opencloud/idp-web.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  opencloud,
-  pnpm_11,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  pnpmBuildHook,
-  nodejs,
-}:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "opencloud-idp-web";
-
-  inherit (opencloud) src version;
-
-  pnpmRoot = "services/idp";
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
-    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pnpmRoot}";
-    fetcherVersion = 4;
-    hash = "sha256-rj6KFrzuINVpxrrel2p2iWtJVH8Zg1jrZEIAs8S+8Qs=";
-  };
-
-  nativeBuildInputs = [
-    nodejs
-    pnpmConfigHook
-    pnpmBuildHook
-    pnpm_11
-  ];
-
-  postBuild = ''
-    mkdir -p services/idp/assets/identifier/static
-    cp -v services/idp/src/images/favicon.svg services/idp/assets/identifier/static/favicon.svg
-    cp -v services/idp/src/images/icon-lilac.svg services/idp/assets/identifier/static/icon-lilac.svg
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -r services/idp/assets $out
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "OpenCloud - IDP Web UI";
-    homepage = "https://github.com/opencloud-eu/opencloud";
-    changelog = "https://github.com/opencloud-eu/opencloud/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      christoph-heiss
-      k900
-    ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 5288e2454db0..553e445785e9 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -13,9 +13,22 @@
   nixosTests,
   nix-update-script,
   versionCheckHook,
+  stdenvNoCC,
+  nodejs,
+  pnpm_11,
+  fetchPnpmDeps,
+  pnpmBuildHook,
+  pnpmConfigHook,
 }:
 
 let
+  version = "7.5.0";
+  src = fetchFromGitHub {
+    owner = "opencloud-eu";
+    repo = "opencloud";
+    tag = "v${version}";
+    hash = "sha256-OMQuNfm9xqXaDexuoDRvvSEoEb7hXEMF7ynRU3CawbI=";
+  };
   bingoBinsMakefile = builtins.concatStringsSep "\n" (
     lib.mapAttrsToList (n: v: "${n} := ${v}\n\\$(${n}):") {
       GO_XGETTEXT = "xgettext";
@@ -25,18 +38,111 @@ let
       PROTOC_GO_INJECT_TAG = "protoc-go-inject-tag";
     }
   );
+  web = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "opencloud-web";
+    version = "7.4.0";
+
+    src = fetchFromGitHub {
+      owner = "opencloud-eu";
+      repo = "web";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-idoR5R97k5ZfYBh7vboXzg2CdbVX5TBPrpL6s1k9qPA=";
+    };
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs) pname version src;
+      pnpm = pnpm_11;
+      fetcherVersion = 4;
+      hash = "sha256-h2QNq51GE8qnLsvPhDobzT/8am0jzbW6Mx6tnungY/k=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      pnpmConfigHook
+      pnpm_11
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir $out
+      cp -r dist/* $out
+      runHook postInstall
+    '';
+
+    passthru.updateScript = nix-update-script { };
+
+    meta = {
+      description = "Web UI for OpenCloud built with Vue.js and TypeScript";
+      homepage = "https://github.com/opencloud-eu/web";
+      changelog = "https://github.com/opencloud-eu/web/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [
+        christoph-heiss
+        k900
+      ];
+      platforms = lib.platforms.all;
+    };
+  });
+
+  idp-web = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "opencloud-idp-web";
+
+    inherit src version;
+
+    pnpmRoot = "services/idp";
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs) pname version src;
+      pnpm = pnpm_11;
+      sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pnpmRoot}";
+      fetcherVersion = 4;
+      hash = "sha256-rj6KFrzuINVpxrrel2p2iWtJVH8Zg1jrZEIAs8S+8Qs=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      pnpmConfigHook
+      pnpmBuildHook
+      pnpm_11
+    ];
+
+    postBuild = ''
+      mkdir -p services/idp/assets/identifier/static
+      cp -v services/idp/src/images/favicon.svg services/idp/assets/identifier/static/favicon.svg
+      cp -v services/idp/src/images/icon-lilac.svg services/idp/assets/identifier/static/icon-lilac.svg
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir $out
+      cp -r services/idp/assets $out
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "OpenCloud - IDP Web UI";
+      homepage = "https://github.com/opencloud-eu/opencloud";
+      changelog = "https://github.com/opencloud-eu/opencloud/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [
+        christoph-heiss
+        k900
+      ];
+      platforms = lib.platforms.all;
+    };
+  });
 in
 buildGoModule (finalAttrs: {
+  inherit version src;
   pname = "opencloud";
-  version = "7.5.0";
-
-  src = fetchFromGitHub {
-    owner = "opencloud-eu";
-    repo = "opencloud";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-OMQuNfm9xqXaDexuoDRvvSEoEb7hXEMF7ynRU3CawbI=";
-  };
-
   postPatch = ''
     echo "${bingoBinsMakefile}" >.bingo/Variables.mk
 
@@ -105,8 +211,7 @@ buildGoModule (finalAttrs: {
   excludedPackages = [ "tests/*" ];
 
   passthru = {
-    web = callPackage ./web.nix { };
-    idp-web = callPackage ./idp-web.nix { };
+    inherit web idp-web;
     tests = { inherit (nixosTests) opencloud; };
     updateScript = nix-update-script { };
   };
diff --git a/pkgs/by-name/op/opencloud/web.nix b/pkgs/by-name/op/opencloud/web.nix
deleted file mode 100644
index f6ab914c9099..000000000000
--- a/pkgs/by-name/op/opencloud/web.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  nodejs,
-  pnpm_11,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  nix-update-script,
-}:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "opencloud-web";
-  version = "7.4.0";
-
-  src = fetchFromGitHub {
-    owner = "opencloud-eu";
-    repo = "web";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-idoR5R97k5ZfYBh7vboXzg2CdbVX5TBPrpL6s1k9qPA=";
-  };
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = "sha256-h2QNq51GE8qnLsvPhDobzT/8am0jzbW6Mx6tnungY/k=";
-  };
-
-  nativeBuildInputs = [
-    nodejs
-    pnpmConfigHook
-    pnpm_11
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    pnpm build
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir $out
-    cp -r dist/* $out
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Web UI for OpenCloud built with Vue.js and TypeScript";
-    homepage = "https://github.com/opencloud-eu/web";
-    changelog = "https://github.com/opencloud-eu/web/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [
-      christoph-heiss
-      k900
-    ];
-    platforms = lib.platforms.all;
-  };
-})
