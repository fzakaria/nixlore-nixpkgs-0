From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocis: drop
Date: Sun, 02 Aug 2026 17:04:16 +0000
Message-ID: <548482.patch.317b868ef78d@nixpkgs.nixlore.dev>
In-Reply-To: <548482@nixpkgs.nixlore.dev>
References: <548482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548482/commits/317b868ef78d83a785b94306b4468fd1488eaf7c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our version is from November 2024 and https://github.com/NixOS/nixpkgs/pull/384343 has not made progress in over a year.
---
 pkgs/by-name/oc/ocis/package.nix       | 107 -------------------------
 pkgs/by-name/oc/ocis/remove-kpop.patch | 107 -------------------------
 pkgs/by-name/oc/ocis/update.sh         |  22 -----
 pkgs/by-name/oc/ocis/web.nix           |  53 ------------
 pkgs/top-level/aliases.nix             |   1 +
 5 files changed, 1 insertion(+), 289 deletions(-)
 delete mode 100644 pkgs/by-name/oc/ocis/package.nix
 delete mode 100644 pkgs/by-name/oc/ocis/remove-kpop.patch
 delete mode 100755 pkgs/by-name/oc/ocis/update.sh
 delete mode 100644 pkgs/by-name/oc/ocis/web.nix

diff --git a/pkgs/by-name/oc/ocis/package.nix b/pkgs/by-name/oc/ocis/package.nix
deleted file mode 100644
index 3ac64c834ce4..000000000000
--- a/pkgs/by-name/oc/ocis/package.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  applyPatches,
-  buildGoModule,
-  callPackage,
-  gnumake,
-  pnpm_9,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  nodejs,
-  ocis,
-}:
-let
-  idp-assets = stdenvNoCC.mkDerivation {
-    pname = "idp-assets";
-    version = "0-unstable-2020-10-14";
-    src = fetchFromGitHub {
-      owner = "owncloud";
-      repo = "assets";
-      rev = "e8b6aeadbcee1865b9df682e9bd78083842d2b5c";
-      hash = "sha256-PzGff2Zx8xmvPYQa4lS4yz2h+y/lerKvUZkYI7XvAUw=";
-    };
-    installPhase = ''
-      mkdir -p $out/share
-      cp logo.svg favicon.ico $out/share/
-    '';
-    dontConfigure = true;
-    dontBuild = true;
-    dontFixup = true;
-  };
-in
-buildGoModule rec {
-  pname = "ocis";
-  version = "5.0.9";
-
-  vendorHash = null;
-
-  src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "owncloud";
-      repo = "ocis";
-      tag = "v${version}";
-      hash = "sha256-TsMrQx+P1F2t66e0tGG0VvRi4W7+pCpDHd0aNsacOsI=";
-    };
-    patches = [
-      # Remove the kpop dependency, whose upstream tarball
-      # (https://download.kopano.io/community/kapp:/kpop-2.2.0.tgz) is no longer
-      # available. Adapted from the upstream fix in v8.0.1
-      # (https://github.com/owncloud/ocis/pull/12043).
-      ./remove-kpop.patch
-    ];
-  };
-
-  nativeBuildInputs = [
-    gnumake
-    nodejs
-    pnpmConfigHook
-    pnpm_9
-  ];
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit
-      pname
-      version
-      src
-      ;
-    pnpm = pnpm_9;
-    sourceRoot = "${src.name}/services/idp";
-    fetcherVersion = 3;
-    hash = "sha256-5iRnRxFJAWePyx83464guOqBqmao2pybaC4sFVPCOqk=";
-  };
-  pnpmRoot = "services/idp";
-
-  buildPhase = ''
-    runHook preBuild
-    cp -r ${ocis.web}/share/* services/web/assets/
-    pnpm -C services/idp build
-
-    mkdir -p services/idp/assets/identifier/static
-    cp -r ${idp-assets}/share/* services/idp/assets/identifier/static/
-
-    make -C ocis VERSION=${version} DATE=${version} build
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin/
-    cp ocis/bin/ocis $out/bin/
-    runHook postInstall
-  '';
-
-  passthru = {
-    web = callPackage ./web.nix { };
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    homepage = "https://github.com/owncloud/web";
-    description = "Next generation frontend for ownCloud Infinite Scale";
-    license = lib.licenses.asl20;
-    mainProgram = "ocis";
-    maintainers = with lib.maintainers; [ xinyangli ];
-  };
-}
diff --git a/pkgs/by-name/oc/ocis/remove-kpop.patch b/pkgs/by-name/oc/ocis/remove-kpop.patch
deleted file mode 100644
index 1db2be43546a..000000000000
--- a/pkgs/by-name/oc/ocis/remove-kpop.patch
+++ /dev/null
@@ -1,107 +0,0 @@
---- a/services/idp/package.json	2026-04-24 21:57:00.890593062 +0300
-+++ b/services/idp/package.json	2026-04-24 21:57:25.907633711 +0300
-@@ -7,7 +7,7 @@
-     "analyze": "source-map-explorer 'build/static/js/*.js'",
-     "build": "node --openssl-legacy-provider scripts/build.js && rm -f build/service-worker.js",
-     "licenses": "NODE_PATH=./node_modules node ../scripts/js-license-ranger.js",
--    "licenses:check": "license-checker-rseidelsohn --summary --relativeLicensePath --onlyAllow 'Python-2.0;Apache*;Apache License, Version 2.0;Apache-2.0;Apache 2.0;Artistic-2.0;BSD;BSD-3-Clause;CC-BY-3.0;CC-BY-4.0;CC0-1.0;ISC;MIT;MPL-2.0;Public Domain;Unicode-TOU;Unlicense;WTFPL;ODC-By-1.0;BlueOak-1.0.0'  --excludePackages 'identifier;kpop;unicoderegexp' --clarificationsFile license-checker-clarifications.json",
-+    "licenses:check": "license-checker-rseidelsohn --summary --relativeLicensePath --onlyAllow 'Python-2.0;Apache*;Apache License, Version 2.0;Apache-2.0;Apache 2.0;Artistic-2.0;BSD;BSD-3-Clause;CC-BY-3.0;CC-BY-4.0;CC0-1.0;ISC;MIT;MPL-2.0;Public Domain;Unicode-TOU;Unlicense;WTFPL;ODC-By-1.0;BlueOak-1.0.0'  --excludePackages 'identifier;unicoderegexp' --clarificationsFile license-checker-clarifications.json",
-     "licenses:csv": "license-checker-rseidelsohn --relativeLicensePath --csv --out ../../third-party-licenses/node/idp/third-party-licenses.csv",
-     "licenses:save": "license-checker-rseidelsohn --relativeLicensePath --out /dev/null --files ../../third-party-licenses/node/idp/third-party-licenses",
-     "lint": "eslint ./**/*.{tsx,ts,jsx,js}",
-@@ -89,7 +89,6 @@
-     "i18next-browser-languagedetector": "^7.1.0",
-     "i18next-http-backend": "^2.2.2",
-     "i18next-resources-to-backend": "^1.1.4",
--    "kpop": "https://download.kopano.io/community/kapp:/kpop-2.2.0.tgz",
-     "query-string": "^8.1.0",
-     "react": "^17.0.2",
-     "react-app-polyfill": "^2.0.0",
-@@ -153,10 +152,5 @@
-     "webpack": "4.47.0",
-     "webpack-manifest-plugin": "4.1.1",
-     "workbox-webpack-plugin": "7.0.0"
--  },
--  "pnpm": {
--    "overrides": {
--      "kpop>cldr": ""
--    }
-   }
- }
---- a/services/idp/pnpm-lock.yaml	2026-04-24 21:57:00.893597991 +0300
-+++ b/services/idp/pnpm-lock.yaml	2026-04-24 21:59:04.272001217 +0300
-@@ -4,9 +4,6 @@
-   autoInstallPeers: true
-   excludeLinksFromLockfile: false
- 
--overrides:
--  kpop>cldr: ''
--
- dependencies:
-   '@fontsource/roboto':
-     specifier: ^5.0.8
-@@ -62,9 +59,6 @@
-   i18next-resources-to-backend:
-     specifier: ^1.1.4
-     version: 1.1.4
--  kpop:
--    specifier: https://download.kopano.io/community/kapp:/kpop-2.2.0.tgz
--    version: '@download.kopano.io/community/kapp+/kpop-2.2.0.tgz(@gluejs/glue@0.3.0)(@material-ui/core@4.12.4)(@material-ui/icons@4.11.3)(notistack@0.8.9)(oidc-client@1.11.5)(react-dom@17.0.2)(react-intl@2.9.0)(react@17.0.2)(render-if@0.1.1)'
-   query-string:
-     specifier: ^8.1.0
-     version: 8.1.0
-@@ -12515,34 +12509,3 @@
-     resolution: {integrity: sha512-rVksvsnNCdJ/ohGc6xgPwyN8eheCxsiLM8mxuE/t/mOVqJewPuO1miLpTHQiRgTKCLexL4MeAFVagts7HmNZ2Q==}
-     engines: {node: '>=10'}
- 
--  '@download.kopano.io/community/kapp+/kpop-2.2.0.tgz(@gluejs/glue@0.3.0)(@material-ui/core@4.12.4)(@material-ui/icons@4.11.3)(notistack@0.8.9)(oidc-client@1.11.5)(react-dom@17.0.2)(react-intl@2.9.0)(react@17.0.2)(render-if@0.1.1)':
--    resolution: {registry: https://registry.npmjs.org/, tarball: https://download.kopano.io/community/kapp:/kpop-2.2.0.tgz}
--    id: '@download.kopano.io/community/kapp+/kpop-2.2.0.tgz'
--    name: kpop
--    version: 2.2.0
--    engines: {node: '>=6.11.0'}
--    peerDependencies:
--      '@gluejs/glue': ^0.3.0
--      '@material-ui/core': ^4.8.0
--      '@material-ui/icons': ^4.5.1
--      notistack: ^0.8.8
--      oidc-client: ^1.9.1
--      react: ^16.8.0
--      react-dom: ^16.8.0
--      react-intl: ^2.6.0
--      render-if: ^0.1.1
--    dependencies:
--      '@gluejs/glue': 0.3.0
--      '@material-ui/core': 4.12.4(@types/react@17.0.65)(react-dom@17.0.2)(react@17.0.2)
--      '@material-ui/icons': 4.11.3(@material-ui/core@4.12.4)(@types/react@17.0.65)(react-dom@17.0.2)(react@17.0.2)
--      cldr: 7.5.0
--      crc32: 0.2.2
--      hsv-rgb: 1.0.0
--      iso-639-1: 2.1.15
--      notistack: 0.8.9(@material-ui/core@4.12.4)(react-dom@17.0.2)(react@17.0.2)
--      oidc-client: 1.11.5
--      react: 17.0.2
--      react-dom: 17.0.2(react@17.0.2)
--      react-intl: 2.9.0(prop-types@15.8.1)(react@17.0.2)
--      render-if: 0.1.1
--    dev: false
---- a/services/idp/src/App.jsx	2026-04-24 21:57:00.894599634 +0300
-+++ b/services/idp/src/App.jsx	2026-04-24 22:24:12.978001165 +0300
-@@ -1,14 +1,12 @@
- import React, { ReactElement, Suspense, lazy } from 'react';
- import PropTypes from 'prop-types';
- 
--import { MuiThemeProvider } from '@material-ui/core/styles';
--import { defaultTheme as theme } from 'kpop/es/theme';
-+import { MuiThemeProvider, createTheme } from '@material-ui/core/styles';
- 
--import 'kpop/static/css/base.css';
--import 'kpop/static/css/scrollbar.css';
--
- import Spinner from './components/Spinner';
- import * as version from './version';
-+
-+const theme = createTheme();
- 
- const LazyMain = lazy(() => import(/* webpackChunkName: "identifier-main" */ './Main'));
- 
diff --git a/pkgs/by-name/oc/ocis/update.sh b/pkgs/by-name/oc/ocis/update.sh
deleted file mode 100755
index 2282a80908ba..000000000000
--- a/pkgs/by-name/oc/ocis/update.sh
+++ /dev/null
@@ -1,22 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq gnugrep nix-update coreutils
-set -ex
-
-TAGS=$(curl -s https://api.github.com/repos/owncloud/ocis/releases | jq -r ".[].tag_name")
-
-for tag in $TAGS; do
-    main_version_old=$(echo "v$UPDATE_NIX_OLD_VERSION" | cut -d'.' -f1)
-    main_version_new=$(echo "$tag" | cut -d'.' -f1)
-
-    # Compare the main versions
-    if [[ "$main_version_old" == "$main_version_new" ]]; then
-        UPDATE_NIX_NEW_VERSION=$tag
-        break
-    else
-        continue
-    fi
-done
-
-OCIS_WEB_VERSION=$(curl -s https://raw.githubusercontent.com/owncloud/ocis/$UPDATE_NIX_NEW_VERSION/services/web/Makefile | grep -oP '(?<=WEB_ASSETS_VERSION = )v[0-9]+\.[0-9]+\.[0-9]+')
-nix-update -vr 'v(.*)' --version=$OCIS_WEB_VERSION ocis.web
-nix-update -vr 'v(.*)' --version=$UPDATE_NIX_NEW_VERSION ocis
diff --git a/pkgs/by-name/oc/ocis/web.nix b/pkgs/by-name/oc/ocis/web.nix
deleted file mode 100644
index c4b1b3df0315..000000000000
--- a/pkgs/by-name/oc/ocis/web.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  nodejs,
-  pnpm_9,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  pnpmBuildHook,
-  fetchFromGitHub,
-}:
-stdenvNoCC.mkDerivation rec {
-  pname = "ocis-web";
-  version = "8.0.5";
-
-  src = fetchFromGitHub {
-    owner = "owncloud";
-    repo = "web";
-    tag = "v${version}";
-    hash = "sha256-hupdtK/V74+X7/eXoDmUjFvSKuhnoOtNQz7o6TLJXG4=";
-  };
-
-  nativeBuildInputs = [
-    nodejs
-    pnpmConfigHook
-    pnpmBuildHook
-    pnpm_9
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share
-    cp -r dist/* $out/share/
-    runHook postInstall
-  '';
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit
-      pname
-      version
-      src
-      ;
-    pnpm = pnpm_9;
-    fetcherVersion = 3;
-    hash = "sha256-EsoGio2D8HZmbe+uuzsOhhwaLMSbJcfV4iUJUaqtA0M=";
-  };
-
-  meta = {
-    homepage = "https://github.com/owncloud/ocis";
-    description = "ownCloud Infinite Scale Stack";
-    maintainers = with lib.maintainers; [ xinyangli ];
-    license = lib.licenses.agpl3Only;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 73efb15c4bc4..175f952d6d50 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1786,6 +1786,7 @@ mapAliases {
   obb = throw "obb has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
   obexfs = throw "'obexfs'  has been removed as it was unmaintained upstream"; # Added 2026-05-31
   obliv-c = throw "obliv-c has been removed from Nixpkgs, as it has been unmaintained upstream for 4 years and does not build with supported GCC versions"; # Added 2025-08-18
+  ocis = throw "'ocis' has been removed because the package was lagging three major versions behind upstream"; # added 2026-08-02
   oclgrind = throw "oclgrind has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   oguri = throw "'oguri' has been removed from nixpkgs because the upstream repository was archived. Please see https://github.com/vilhalmer/oguri#notice-unmaintained for upstream's suggested replacements."; # Added 2026-05-04
   oil = throw "'oil' has been renamed to/replaced by 'oils-for-unix'"; # Converted to throw 2025-10-27
