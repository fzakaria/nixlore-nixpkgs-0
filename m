From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] qq: package version configuration with writeShellApplication
Date: Wed, 04 Nov 2026 17:02:09 +0000
Message-ID: <583236.patch.af388b39aca1@nixpkgs.nixlore.dev>
In-Reply-To: <583236@nixpkgs.nixlore.dev>
References: <583236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583236/commits/af388b39aca118893d7d0358922cbe0ec8cfdaed
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qq/qq/linux.nix         | 15 ++++++++++++---
 pkgs/by-name/qq/qq/package.nix       |  4 +++-
 pkgs/by-name/qq/qq/version-config.sh |  6 ++----
 3 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/qq/qq/linux.nix b/pkgs/by-name/qq/qq/linux.nix
index ecd12ab1100f..8e04da4429ca 100644
--- a/pkgs/by-name/qq/qq/linux.nix
+++ b/pkgs/by-name/qq/qq/linux.nix
@@ -5,12 +5,14 @@
   makeShellWrapper,
   wrapGAppsHook3,
   dpkg,
-  writeShellScript,
+  writeShellApplication,
 
   alsa-lib,
   at-spi2-core,
+  coreutils,
   cups,
   glib,
+  gnused,
   gtk3,
   libdrm,
   libpulseaudio,
@@ -91,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
       "''${gappsWrapperArgs[@]}" ${lib.optionalString disableAutoUpdate ''
         \
         --set INTERNAL_VERSION "$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' $out/opt/QQ/resources/app/package.json)" \
-        --run '${finalAttrs.passthru.versionConfigScript} || true'
+        --run '${lib.getExe finalAttrs.passthru.versionConfigScript} || true'
       ''}
 
     # https://aur.archlinux.org/cgit/aur.git/commit/?h=linuxqq&id=f7644776ee62fa20e5eb30d0b1ba832513c77793
@@ -108,7 +110,14 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = passthru finalAttrs // {
-    versionConfigScript = writeShellScript "qq-version-config.sh" (lib.readFile ./version-config.sh);
+    versionConfigScript = writeShellApplication {
+      name = "qq-version-config.sh";
+      runtimeInputs = [
+        coreutils
+        gnused
+      ];
+      text = lib.readFile ./version-config.sh;
+    };
   };
   meta = meta finalAttrs;
 })
diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index 72ae343f901e..292a681ad50b 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -9,12 +9,14 @@
   dpkg,
   makeShellWrapper,
   wrapGAppsHook3,
-  writeShellScript,
+  writeShellApplication,
 
   alsa-lib,
   at-spi2-core,
+  coreutils,
   cups,
   glib,
+  gnused,
   gtk3,
   libGL,
   libayatana-appindicator,
diff --git a/pkgs/by-name/qq/qq/version-config.sh b/pkgs/by-name/qq/qq/version-config.sh
index 8bfd3994ab06..3b16f9ce923a 100644
--- a/pkgs/by-name/qq/qq/version-config.sh
+++ b/pkgs/by-name/qq/qq/version-config.sh
@@ -1,6 +1,4 @@
-set -e
-
-if [[ -z "$INTERNAL_VERSION" ]]; then
+if [[ -z "${INTERNAL_VERSION:-}" ]]; then
   echo "INTERNAL_VERSION is not set, skipping version config management"
   exit 0
 fi
@@ -37,7 +35,7 @@ fi
 
 cat > "$CONFIG_PATH" << EOF
 {
-  "_comment": "This file is managed by the qq-version-config.sh to disable auto updates, do not edit it manually. Set the `disableAutoUpdate` option to false to disable this behavior.",
+  "_comment": "This file is managed by the qq-version-config.sh to disable auto updates, do not edit it manually. Set the \`disableAutoUpdate\` option to false to disable this behavior.",
   "baseVersion": "$INTERNAL_VERSION",
   "curVersion": "$INTERNAL_VERSION",
   "buildId": "${INTERNAL_VERSION##*-}"
