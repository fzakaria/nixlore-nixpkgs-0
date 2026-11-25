From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] jetbrains-jdk: 25.0.2b432.48 -> 25.0.3b508.4
Date: Wed, 25 Nov 2026 13:10:30 +0000
Message-ID: <593057.patch.a9b88baa8637@nixpkgs.nixlore.dev>
In-Reply-To: <593057@nixpkgs.nixlore.dev>
References: <593057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593057/commits/a9b88baa863792d5a14cd42dbebc391d0d46c6d3
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit af9f9241b9fc54ff5cd6d575012a6d6a3b9f60fe)
---
 .../compilers/jetbrains-jdk/default.nix       | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index e4d9b77491a0..0bd358489aa9 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   callPackage,
   fetchurl,
   jetbrains,
@@ -8,6 +9,7 @@
   wayland-scanner,
   wayland-protocols,
   libxkbcommon,
+  speechd-minimal,
 }:
 
 let
@@ -26,8 +28,8 @@ let
   # cd jetbrainsruntime
   # git tag --points-at [revision]
   # Look for the line that starts with jbr-
-  javaVersion = "25.0.2";
-  build = "432.48";
+  javaVersion = "25.0.3";
+  build = "508.4";
 in
 callPackage ./common.nix
   {
@@ -36,12 +38,21 @@ callPackage ./common.nix
   {
     inherit javaVersion build;
     # run `git log -1 --pretty=%ct` in jdk repo for new value on update
-    sourceDateEpoch = 1777242155;
-    srcHash = "sha256-BKyvBUKtg+JbZNuH/RZY87eJng6Eyd6L3cOwcOgOx/Y=";
+    sourceDateEpoch = 1780959777;
+    srcHash = "sha256-N+7D++Cxu0RGWChEWW8gtNz7E2I8qM2AFbXv4luAXto=";
     homePath = "${jetbrains.jdk}/lib/openjdk";
     jcefPackage = jetbrains.jcef;
     extraBuildPhase = ''
       cp -r ${gtk-protocols.out} gtk-shell.xml
+
+      # JBR hardcodes the speech-dispatcher header location to
+      # /usr/include/speech-dispatcher in its mkimages scripts.
+      substituteInPlace \
+        jb/project/tools/linux/scripts/mkimages_x64.sh \
+        jb/project/tools/linux/scripts/mkimages_aarch64.sh \
+        --replace-fail \
+          "--with-speechd-include=/usr/include/speech-dispatcher" \
+          "--with-speechd-include=${lib.getDev speechd-minimal}/include/speech-dispatcher"
     '';
     vendorVersionString = "nix/JBR-${javaVersion}-b${build}${if withJcef then "-jcef" else ""}";
     extraConfigureFlags = [
