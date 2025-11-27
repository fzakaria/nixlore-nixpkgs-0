From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl: 3.6.18 -> 3.7.6
Date: Thu, 27 Nov 2025 04:35:03 +0000
Message-ID: <465491.patch.fcbfd77fce1e@nixpkgs.nixlore.dev>
In-Reply-To: <465491@nixpkgs.nixlore.dev>
References: <465491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465491/commits/fcbfd77fce1ea2a25e171efb0bf01f809ffd2fb2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Moraxyc Xu <i@moraxyc.com>
(cherry picked from commit b99f95e158659a333100102a2ab4b713084b003f)
---
 pkgs/by-name/hm/hmcl/package.nix | 19 +++++++++++++++----
 pkgs/by-name/hm/hmcl/update.nix  |  2 +-
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index 0d12bcc13811..32dced713ba7 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hmcl";
-  version = "3.6.18";
+  version = "3.7.6";
 
   src = fetchurl {
     # HMCL has built-in keys, such as the Microsoft OAuth secret and the CurseForge API key.
     # See https://github.com/HMCL-dev/HMCL/blob/refs/tags/release-3.6.12/.github/workflows/gradle.yml#L26-L28
-    url = "https://github.com/HMCL-dev/HMCL/releases/download/release-${finalAttrs.version}/HMCL-${finalAttrs.version}.jar";
-    hash = "sha256-x8UcHdBYXdnTabJh2hxsknYipYNBJW2vKxJKHhryMLQ=";
+    url = "https://github.com/HMCL-dev/HMCL/releases/download/v${finalAttrs.version}/HMCL-${finalAttrs.version}.jar";
+    hash = "sha256-bgZsQ/5CUeOkbahIV0hQSPHrYfK+EaAIV6uMZzpLOVM=";
   };
 
   icon = fetchurl {
@@ -106,11 +106,14 @@ stdenv.mkDerivation (finalAttrs: {
           alsa-lib
         ]
       );
+      hmclJdk' = hmclJdk.override {
+        enableJavaFX = true; # Necessary for hardware acceleration.
+      };
     in
     ''
       runHook preFixup
 
-      makeBinaryWrapper ${hmclJdk}/bin/java $out/bin/hmcl \
+      makeBinaryWrapper ${hmclJdk'}/bin/java $out/bin/hmcl \
         --add-flags "-jar $out/lib/hmcl/hmcl.jar" \
         --set LD_LIBRARY_PATH ${libpath} \
         --prefix PATH : "${lib.makeBinPath minecraftJdks}"\
@@ -128,6 +131,14 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "hmcl";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.gpl3Only;
+    longDescription = ''
+      Hello Minecraft! Launcher (HMCL) is a free, open-source, and cross-platform Minecraft launcher.
+      It provides comprehensive support for managing multiple game versions and mod loaders,
+      including Forge, NeoForge, Fabric, Quilt, LiteLoader, and OptiFine.
+
+      Note: HMCL manages the Terracotta binary internally. On NixOS, Terracotta-related features
+      require `programs.nix-ld` to be enabled, as the runtime-downloaded binary is not patched.
+    '';
     maintainers = with lib.maintainers; [
       daru-san
       moraxyc
diff --git a/pkgs/by-name/hm/hmcl/update.nix b/pkgs/by-name/hm/hmcl/update.nix
index 9b974524f79b..05cf64efb00f 100644
--- a/pkgs/by-name/hm/hmcl/update.nix
+++ b/pkgs/by-name/hm/hmcl/update.nix
@@ -27,7 +27,7 @@ writeShellApplication {
     }
 
     version=$(get_latest_release)
-    version="''${version#release-}"
+    version="''${version#v-}"
 
     if [[ "$oldVersion" == "$version" ]]; then
         echo "Already up to date!"
