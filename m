From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genymotion: 3.8.0 -> 3.11.0; add update script; add ulysseszhan to maintainers
Date: Fri, 16 Oct 2026 15:52:06 +0000
Message-ID: <574888.patch.62adadf24d6c@nixpkgs.nixlore.dev>
In-Reply-To: <574888@nixpkgs.nixlore.dev>
References: <574888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574888/commits/62adadf24d6c8f8af6a54eedc0eca29cfa357578
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
(cherry picked from commit 0f8428d8cb192bc555b82f84bf1afef64bb4e112)
---
 pkgs/by-name/ge/genymotion/package.nix | 45 +++++++++++++++++++-------
 pkgs/by-name/ge/genymotion/update.sh   | 12 +++++++
 2 files changed, 45 insertions(+), 12 deletions(-)
 create mode 100755 pkgs/by-name/ge/genymotion/update.sh

diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
index 97b751b4e336..08b406a5b03c 100644
--- a/pkgs/by-name/ge/genymotion/package.nix
+++ b/pkgs/by-name/ge/genymotion/package.nix
@@ -3,6 +3,8 @@
   lib,
   fetchurl,
   makeWrapper,
+  # instead of default patchelf, for bundled qemu binaries have non-contiguous PT_NOTE segments
+  patchelfUnstable,
   which,
   zlib,
   libGL,
@@ -23,6 +25,11 @@
   libxmu,
   libxi,
   libxext,
+  nss,
+  nspr,
+  expat,
+  libxcb,
+  alsa-lib,
 }:
 
 let
@@ -45,34 +52,43 @@ let
     gdk-pixbuf
     gtk3
     pixman
+    nss
+    nspr
+    expat
+    libxcb
+    alsa-lib
   ];
   libPath = lib.makeLibraryPath packages;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "genymotion";
-  version = "3.8.0";
+  version = "3.11.0";
   src = fetchurl {
-    url = "https://dl.genymotion.com/releases/genymotion-${version}/genymotion-${version}-linux_x64.bin";
-    name = "genymotion-${version}-linux_x64.bin";
-    sha256 = "sha256-Tgp9ud/Tq0K9ADf/POr+luuFm+QBWMucjKTbELbIveo=";
+    url = "https://dl.genymotion.com/releases/genymotion-${finalAttrs.version}/genymotion-${finalAttrs.version}-linux_x64.run";
+    name = "genymotion-${finalAttrs.version}-linux_x64.run";
+    hash = "sha256-jNcnr0C0N6UGdN9qZqRnFZnJhuo/Ft5j/CG7s5TKBS8=";
   };
 
   nativeBuildInputs = [
     makeWrapper
     which
     xdg-utils
+    patchelfUnstable
   ];
 
   unpackPhase = ''
     mkdir -p phony-home $out/share/applications
     export HOME=$TMP/phony-home
 
-    mkdir ${pname}
-    echo "y" | sh $src -d ${pname}
-    sourceRoot=${pname}
+    mkdir genymotion
+    sh $src --yes -d genymotion
+    sourceRoot=genymotion
 
-    substitute phony-home/.local/share/applications/genymobile-genymotion.desktop \
-      $out/share/applications/genymobile-genymotion.desktop --replace "$TMP/${pname}" "$out/libexec"
+    for desktopFile in genymotion-launchpad genymotion-player; do
+      substitute phony-home/.local/share/applications/$desktopFile.desktop \
+        $out/share/applications/$desktopFile.desktop \
+        --replace-fail "$TMP/genymotion" "$out/libexec"
+    done
   '';
 
   installPhase = ''
@@ -113,6 +129,8 @@ stdenv.mkDerivation rec {
     rm $out/libexec/genymotion/libxkbcommon*
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Fast and easy Android emulation";
     longDescription = ''
@@ -124,6 +142,9 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = [ lib.maintainers.puffnfresh ];
+    maintainers = with lib.maintainers; [
+      puffnfresh
+      ulysseszhan
+    ];
   };
-}
+})
diff --git a/pkgs/by-name/ge/genymotion/update.sh b/pkgs/by-name/ge/genymotion/update.sh
new file mode 100755
index 000000000000..d2fdf3fc4242
--- /dev/null
+++ b/pkgs/by-name/ge/genymotion/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+evalAttr() {
+  nix-instantiate --eval --raw --attr "$1"
+}
+
+userAgent="Genymobile Genymotion $(evalAttr genymotion.version) - Linux nixos $(evalAttr stdenv.version)"
+releaseInfo="$(curl -sL -A "$userAgent" https://cloud.genymotion.com/launchpad/last_version/linux/x64/)"
+nix-update --version "$(echo "$releaseInfo" | jq -r .version)" genymotion
