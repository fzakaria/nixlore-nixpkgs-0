From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tidal-hifi: add updateScript
Date: Mon, 02 Feb 2026 02:54:31 +0000
Message-ID: <486137.patch.d29a858b1bf1@nixpkgs.nixlore.dev>
In-Reply-To: <486137@nixpkgs.nixlore.dev>
References: <486137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486137/commits/d29a858b1bf192e7556c94c57b369f2d5228f4b2
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidal-hifi/electron.nix |  5 +++-
 pkgs/by-name/ti/tidal-hifi/package.nix  | 35 +++++++++++++++++++++----
 2 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ti/tidal-hifi/electron.nix b/pkgs/by-name/ti/tidal-hifi/electron.nix
index 96c9a4b7491c..6a24a90bf7da 100644
--- a/pkgs/by-name/ti/tidal-hifi/electron.nix
+++ b/pkgs/by-name/ti/tidal-hifi/electron.nix
@@ -21,7 +21,10 @@ in
       name = "castlabs-electron-${version}";
       inherit version;
       pname = "castlabs-electron";
-      passthru.dist = final.finalPackage.outPath;
+      passthru = {
+        dist = final.finalPackage.outPath;
+        src = final.finalPackage;
+      };
 
       meta = {
         license = lib.licenses.unfreeRedistributable;
diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index f2a73b57b1b9..2b3c106d6383 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -42,13 +42,16 @@
   libsecret,
   libpulseaudio,
   speechd-minimal,
+  writeShellScript,
+  yq,
+  curl,
+  nix-update,
+  common-updater-scripts,
 
   castlabs-electron ? callPackage ./electron.nix { },
 }:
 
 let
-  version = "6.0.1";
-
   electronLibPath = lib.makeLibraryPath [
     alsa-lib
     at-spi2-atk
@@ -89,12 +92,12 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "tidal-hifi";
-  inherit version;
+  version = "6.0.1";
 
   src = fetchFromGitHub {
     owner = "Mastermindzh";
     repo = "tidal-hifi";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-wc8KsZGNjaIG9sijVGEzoJ7ZTmu4xX8b/ETjlMkNyDs=";
   };
 
@@ -187,8 +190,30 @@ buildNpmPackage (finalAttrs: {
       "''${gappsWrapperArgs[@]}"
   '';
 
+  passthru = {
+    inherit castlabs-electron;
+    updateScript = writeShellScript "update" ''
+      set -xeuo pipefail
+      export PATH="${
+        lib.makeBinPath [
+          nix-update
+          yq
+          curl
+          common-updater-scripts
+        ]
+      }:$PATH"
+
+      nix-update 'tidal-hifi'
+
+      TIDAL_VERSION="$(nix-instantiate --eval --raw -A 'tidal-hifi.version')"
+      NEW_VERSION="$(curl --silent "https://raw.githubusercontent.com/Mastermindzh/tidal-hifi/refs/tags/$TIDAL_VERSION/build/electron-builder.base.yml" | yq -r '.electronVersion')"
+
+      NIXPKGS_ALLOW_UNFREE=1 update-source-version tidal-hifi.castlabs-electron "$NEW_VERSION"
+    '';
+  };
+
   meta = {
-    changelog = "https://github.com/Mastermindzh/tidal-hifi/releases/tag/${version}";
+    changelog = "https://github.com/Mastermindzh/tidal-hifi/releases/tag/${finalAttrs.version}";
     description = "Web version of Tidal running in Electron with Hi-Fi support thanks to Widevine";
     homepage = "https://github.com/Mastermindzh/tidal-hifi";
     license = lib.licenses.mit;
