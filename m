From: "Jonas de Faria Alves" <jonasfa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-cli: add passthru.updateScript
Date: Mon, 26 Oct 2026 20:11:19 +0000
Message-ID: <579374.patch.5cb726f7aecb@nixpkgs.nixlore.dev>
In-Reply-To: <579374@nixpkgs.nixlore.dev>
References: <579374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579374/commits/5cb726f7aecb367cbe4b4eb7c32c9d2ce977c189
X-GitHub-Login: jonasfa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-cli/package.nix | 34 +++++++++++++++----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
index 95dd81c5cea8..985e14224784 100644
--- a/pkgs/by-name/an/android-cli/package.nix
+++ b/pkgs/by-name/an/android-cli/package.nix
@@ -5,38 +5,33 @@
   autoPatchelfHook,
   writableTmpDirAsHomeHook,
   versionCheckHook,
+  writeScript,
 }:
 
 let
   version = "1.0.15498356";
   platformData = {
-    x86_64-linux = {
+    x86_64-linux = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/linux_x86_64/android-cli";
       hash = "sha256-TmwLwLKqnMCxWwtX8m50KflmisfeG3PjZsBs7z9vccU=";
     };
-    aarch64-darwin = {
+    aarch64-darwin = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/darwin_arm64/android-cli";
       hash = "sha256-E3PC0Ivf6MoYRQu56dSD/49LI8DJZhXL27/o6daH0Sg=";
     };
   };
 
-  systemData =
-    platformData.${stdenv.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "android-cli";
   inherit version;
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  src = fetchurl {
-    name = "android-cli";
-    url = systemData.url;
-    hash = systemData.hash;
-  };
+  src =
+    platformData.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   dontUnpack = true;
 
@@ -62,6 +57,19 @@ stdenv.mkDerivation {
 
   versionCheckKeepEnvironment = [ "HOME" ];
 
+  passthru = {
+    inherit platformData;
+    updateScript = writeScript "updater" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl gnugrep coreutils common-updater-scripts
+      set -eu -o pipefail
+      latestVersion="$(curl -sS https://developer.android.com/tools/agents/android-cli/release-notes.md.txt | grep -E "^## Version" | head -n1 | cut -d' ' -f3 | cut -d- -f3-)"
+      for platform in ${toString finalAttrs.meta.platforms}; do
+        update-source-version android-cli "$latestVersion" --ignore-same-version --source-key=passthru.platformData.$platform
+      done
+    '';
+  };
+
   meta = with lib; {
     description = "Android Command-Line Tool (CLI) by Google";
     homepage = "https://developer.android.com/tools/agents/android-cli";
@@ -75,4 +83,4 @@ stdenv.mkDerivation {
     ];
     mainProgram = "android";
   };
-}
+})
