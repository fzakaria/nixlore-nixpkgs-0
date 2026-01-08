From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] element-desktop: 1.12.6 -> 1.12.7
Date: Thu, 08 Jan 2026 15:45:37 +0000
Message-ID: <478110.patch.0ae0c7059f4c@nixpkgs.nixlore.dev>
In-Reply-To: <478110@nixpkgs.nixlore.dev>
References: <478110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478110/commits/0ae0c7059f4c7c721f47071d5ff84ce1828b46d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/element-desktop/releases/tag/v1.12.7
Changelog: https://github.com/element-hq/element-desktop/compare/v1.12.6...v1.12.7

This release removes the deprecated keytar dependency.

(cherry picked from commit f453dab128be7c2fe08b2e248c0b4b1d3f610c3b)
---
 .../element-desktop/element-desktop-pin.nix   |  6 +-
 .../el/element-desktop/keytar/default.nix     | 71 -------------------
 .../el/element-desktop/keytar/pin.json        |  5 --
 .../el/element-desktop/keytar/update.sh       | 36 ----------
 pkgs/by-name/el/element-desktop/package.nix   | 18 -----
 5 files changed, 3 insertions(+), 133 deletions(-)
 delete mode 100644 pkgs/by-name/el/element-desktop/keytar/default.nix
 delete mode 100644 pkgs/by-name/el/element-desktop/keytar/pin.json
 delete mode 100755 pkgs/by-name/el/element-desktop/keytar/update.sh

diff --git a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
index ae3089d89bb3..e4b777e34ead 100644
--- a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
+++ b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.12.6";
+  "version" = "1.12.7";
   "hashes" = {
-    "desktopSrcHash" = "sha256-3CuEFbota6MPVLPeHkXgtb0OmDW91w08+XVnT3mDHaI=";
-    "desktopYarnHash" = "sha256-SPXbp+6zmwXD0uN4ByV6kIni+DGQT8evYMioH1NZJVU=";
+    "desktopSrcHash" = "sha256-VnZyNrylYbKhd9YyuoUSJWbTEphOsTivbbYIUeEZv2U=";
+    "desktopYarnHash" = "sha256-SAIoJRX06oE4j2Gjb/0MSiUa0UGYkQmuyuV90VRbFtk=";
   };
 }
diff --git a/pkgs/by-name/el/element-desktop/keytar/default.nix b/pkgs/by-name/el/element-desktop/keytar/default.nix
deleted file mode 100644
index b8fb11b92a55..000000000000
--- a/pkgs/by-name/el/element-desktop/keytar/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nodejs,
-  python3,
-  removeReferencesTo,
-  pkg-config,
-  libsecret,
-  xcbuild,
-  fetchNpmDeps,
-  npmHooks,
-  electron,
-}:
-
-let
-  pinData = lib.importJSON ./pin.json;
-in
-stdenv.mkDerivation rec {
-  pname = "keytar-forked";
-  inherit (pinData) version;
-
-  src = fetchFromGitHub {
-    owner = "shiftkey";
-    repo = "node-keytar";
-    rev = "v${version}";
-    hash = pinData.srcHash;
-  };
-
-  nativeBuildInputs = [
-    nodejs
-    python3
-    pkg-config
-    npmHooks.npmConfigHook
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin xcbuild;
-
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libsecret ];
-
-  npmDeps = fetchNpmDeps {
-    inherit src;
-    hash = pinData.npmHash;
-  };
-
-  doCheck = false;
-
-  postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    pkg-config() { "''${PKG_CONFIG}" "$@"; }
-    export -f pkg-config
-  '';
-
-  npmFlags = [
-    # Make sure the native modules are built against electron's ABI
-    "--nodedir=${electron.headers}"
-    # https://nodejs.org/api/os.html#osarch
-    "--arch=${stdenv.hostPlatform.node.arch}"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    shopt -s extglob
-    rm -rf node_modules
-    mkdir -p $out
-    cp -r ./!(build) $out
-    install -D -t $out/build/Release build/Release/keytar.node
-    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} $out/build/Release/keytar.node
-    runHook postInstall
-  '';
-
-  disallowedReferences = [ stdenv.cc.cc ];
-}
diff --git a/pkgs/by-name/el/element-desktop/keytar/pin.json b/pkgs/by-name/el/element-desktop/keytar/pin.json
deleted file mode 100644
index 5eba4a97a822..000000000000
--- a/pkgs/by-name/el/element-desktop/keytar/pin.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "7.10.0",
-  "srcHash": "sha256-G0IYBVB37ANnI/XEyzahs9DbTQLgUKmkDoGryRkra08=",
-  "npmHash": "sha256-bd4YK3AuD0N5Q9ijx1jqBRBL0WADhw1ZlaxspEctse4="
-}
diff --git a/pkgs/by-name/el/element-desktop/keytar/update.sh b/pkgs/by-name/el/element-desktop/keytar/update.sh
deleted file mode 100755
index 9b8d014f03c9..000000000000
--- a/pkgs/by-name/el/element-desktop/keytar/update.sh
+++ /dev/null
@@ -1,36 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=../../../../../../ -i bash -p wget prefetch-npm-deps nix-prefetch-github
-
-if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then
-  echo "Regenerates packaging data for the keytar package."
-  echo "Usage: $0 [git release tag]"
-  exit 1
-fi
-
-version="$1"
-
-set -euo pipefail
-
-if [ -z "$version" ]; then
-  version="$(wget -O- "https://api.github.com/repos/atom/node-keytar/releases?per_page=1" | jq -r '.[0].tag_name')"
-fi
-
-# strip leading "v"
-version="${version#v}"
-
-SRC="https://raw.githubusercontent.com/atom/node-keytar/v$version"
-
-wget "$SRC/package-lock.json"
-wget "$SRC/package.json"
-npm_hash=$(prefetch-npm-deps package-lock.json)
-rm -rf node_modules package.json package-lock.json
-
-src_hash=$(nix-prefetch-github atom node-keytar --rev v${version} | jq -r .hash)
-
-cat > pin.json << EOF
-{
-  "version": "$version",
-  "srcHash": "$src_hash",
-  "npmHash": "$npm_hash"
-}
-EOF
diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 87ab330417bd..28b3c267ba46 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -13,7 +13,6 @@
   callPackage,
   desktopToDarwinBundle,
   typescript,
-  useKeytar ? true,
   # command line arguments which are always set
   commandLineArgs ? "",
 }:
@@ -23,9 +22,6 @@ let
   inherit (pinData.hashes) desktopSrcHash desktopYarnHash;
   executableName = "element-desktop";
   electron = electron_38;
-  keytar = callPackage ./keytar {
-    inherit electron;
-  };
   seshat = callPackage ./seshat { };
 in
 stdenv.mkDerivation (
@@ -90,9 +86,6 @@ stdenv.mkDerivation (
       yarn --offline run i18n:sort
       yarn --offline run build:res
 
-      chmod -R a+w node_modules/keytar-forked
-      rm -rf node_modules/matrix-seshat node_modules/keytar-forked
-      ${lib.optionalString useKeytar "ln -s ${keytar} node_modules/keytar-forked"}
       ln -s $seshat node_modules/matrix-seshat
 
       runHook postBuild
@@ -158,17 +151,6 @@ stdenv.mkDerivation (
     passthru = {
       # run with: nix-shell ./maintainers/scripts/update.nix --argstr package element-desktop
       updateScript = ./update.sh;
-
-      # TL;DR: keytar is optional while seshat isn't.
-      #
-      # This prevents building keytar when `useKeytar` is set to `false`, because
-      # if libsecret is unavailable (e.g. set to `null` or fails to build), then
-      # this package wouldn't even considered for building because
-      # "one of the dependencies failed to build",
-      # although the dependency wouldn't even be used.
-      #
-      # It needs to be `passthru` anyways because other packages do depend on it.
-      inherit keytar;
     };
 
     meta = {
