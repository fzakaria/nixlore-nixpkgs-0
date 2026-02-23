From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass: add update script
Date: Mon, 23 Feb 2026 14:13:05 +0000
Message-ID: <493339.patch.a685d0f88290@nixpkgs.nixlore.dev>
In-Reply-To: <493339@nixpkgs.nixlore.dev>
References: <493339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493339/commits/a685d0f88290c1aac2466fb4e84579239401b6da
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass/darwin.nix  | 16 +++++----
 pkgs/by-name/pr/proton-pass/linux.nix   | 14 ++++----
 pkgs/by-name/pr/proton-pass/package.nix | 46 +++++++++++++++++++++++--
 3 files changed, 61 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass/darwin.nix b/pkgs/by-name/pr/proton-pass/darwin.nix
index 78a06f105c1f..6c5d2afa3dc2 100644
--- a/pkgs/by-name/pr/proton-pass/darwin.nix
+++ b/pkgs/by-name/pr/proton-pass/darwin.nix
@@ -1,19 +1,21 @@
 {
   stdenv,
+  undmg,
   pname,
   version,
+  passthru,
   meta,
-  undmg,
-  fetchurl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  inherit pname version meta;
+  inherit
+    pname
+    version
+    passthru
+    meta
+    ;
 
-  src = fetchurl {
-    url = "https://proton.me/download/PassDesktop/darwin/universal/ProtonPass_${version}.dmg";
-    hash = "sha256-oo02IYOKZEsr0+4zimSFkutTGuS63ZvMZTeUTapZrVw=";
-  };
+  src = passthru.sources.${stdenv.hostPlatform.system};
 
   nativeBuildInputs = [ undmg ];
 
diff --git a/pkgs/by-name/pr/proton-pass/linux.nix b/pkgs/by-name/pr/proton-pass/linux.nix
index 2c0f3d270e82..ad7614c2d1aa 100644
--- a/pkgs/by-name/pr/proton-pass/linux.nix
+++ b/pkgs/by-name/pr/proton-pass/linux.nix
@@ -6,13 +6,18 @@
   asar,
   lib,
   version,
-  fetchurl,
   pname,
+  passthru,
   meta,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
-  inherit pname version meta;
+  inherit
+    pname
+    version
+    passthru
+    meta
+    ;
 
   nativeBuildInputs = [
     dpkg
@@ -20,10 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     asar
   ];
 
-  src = fetchurl {
-    url = "https://proton.me/download/pass/linux/x64/proton-pass_${version}_amd64.deb";
-    hash = "sha256-i5QQ1uzQ2tSDX4I/APL60QcHh9Ovc7ciueRnz7cZUuE=";
-  };
+  src = passthru.sources.${stdenvNoCC.hostPlatform.system};
 
   dontConfigure = true;
   dontBuild = true;
diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
index cff9973779d4..d16a85fdef4a 100644
--- a/pkgs/by-name/pr/proton-pass/package.nix
+++ b/pkgs/by-name/pr/proton-pass/package.nix
@@ -2,11 +2,48 @@
   lib,
   stdenv,
   callPackage,
+  fetchurl,
+  writeShellScript,
+  curl,
+  jq,
+  common-updater-scripts,
 }:
 let
   pname = "proton-pass";
   version = "1.34.2";
 
+  passthru = {
+    sources = {
+      "x86_64-linux" = fetchurl {
+        url = "https://proton.me/download/pass/linux/x64/proton-pass_${version}_amd64.deb";
+        hash = "sha256-i5QQ1uzQ2tSDX4I/APL60QcHh9Ovc7ciueRnz7cZUuE=";
+      };
+      "aarch64-darwin" = fetchurl {
+        url = "https://proton.me/download/pass/macos/ProtonPass_${version}.dmg";
+        hash = "sha256-oo02IYOKZEsr0+4zimSFkutTGuS63ZvMZTeUTapZrVw=";
+      };
+      "x86_64-darwin" = passthru.sources."aarch64-darwin";
+    };
+    updateScript = writeShellScript "update-proton-pass" ''
+      set -o errexit
+      export PATH="${
+        lib.makeBinPath [
+          curl
+          jq
+          common-updater-scripts
+        ]
+      }"
+      NEW_VERSION=$(curl --silent https://proton.me/download/PassDesktop/linux/x64/version.json | jq -r '[.Releases[] | select(.CategoryName == "Stable")] | first | .Version')
+      if [[ "${version}" = "$NEW_VERSION" ]]; then
+          echo "The new version is the same as the old version."
+          exit 0
+      fi
+      for platform in ${lib.escapeShellArgs meta.platforms}; do
+        update-source-version "proton-pass" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+      done
+    '';
+  };
+
   meta = {
     description = "Desktop application for Proton Pass";
     homepage = "https://proton.me/pass";
@@ -17,11 +54,16 @@ let
       sebtm
       shunueda
     ];
-    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
+    platforms = builtins.attrNames passthru.sources;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "proton-pass";
   };
 in
 callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
-  inherit pname version meta;
+  inherit
+    pname
+    version
+    passthru
+    meta
+    ;
 }
