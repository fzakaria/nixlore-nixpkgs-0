From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ns-usbloader: modernize
Date: Fri, 20 Nov 2026 19:35:25 +0000
Message-ID: <590977.patch.c9237336d634@nixpkgs.nixlore.dev>
In-Reply-To: <590977@nixpkgs.nixlore.dev>
References: <590977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590977/commits/c9237336d6346def65c4d4b5752593e6061a9135
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ns/ns-usbloader/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ns/ns-usbloader/package.nix b/pkgs/by-name/ns/ns-usbloader/package.nix
index f837968f824b..5bd96d90d767 100644
--- a/pkgs/by-name/ns/ns-usbloader/package.nix
+++ b/pkgs/by-name/ns/ns-usbloader/package.nix
@@ -15,8 +15,6 @@
   librsvg,
 }:
 let
-  pkgDescription = "All-in-one tool for managing Nintendo Switch homebrew";
-
   selectSystem =
     attrs:
     attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
@@ -25,15 +23,15 @@ let
   jdk = zulu25.override { enableJavaFX = true; };
 
 in
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "ns-usbloader";
   version = "7.4";
 
   src = fetchFromGitHub {
     owner = "developersu";
     repo = "ns-usbloader";
-    rev = "v${version}";
-    sha256 = "sha256-5ZsJHDKtoRhXBmvjH2jwJaHtR1FuVA4A3YOWUEBC3P4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5ZsJHDKtoRhXBmvjH2jwJaHtR1FuVA4A3YOWUEBC3P4=";
   };
 
   patches = [
@@ -101,7 +99,7 @@ maven.buildMavenPackage rec {
     runHook preInstall
 
     mkdir -p $out/share/java
-    install -Dm644 target/ns-usbloader-${version}${lib.optionalString stdenv.hostPlatform.isAarch64 "-mac+linux-aarch64"}.jar $out/share/java/ns-usbloader.jar
+    install -Dm644 target/ns-usbloader-${finalAttrs.version}${lib.optionalString stdenv.hostPlatform.isAarch64 "-mac+linux-aarch64"}.jar $out/share/java/ns-usbloader.jar
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/lib/udev/rules.d
@@ -144,7 +142,7 @@ maven.buildMavenPackage rec {
       type = "Application";
       name = "ns-usbloader";
       desktopName = "NS-USBLoader";
-      comment = pkgDescription;
+      comment = finalAttrs.meta.description;
       exec = "ns-usbloader";
       icon = "ns-usbloader";
       categories = [ "Game" ];
@@ -157,11 +155,11 @@ maven.buildMavenPackage rec {
   ];
 
   meta = {
-    description = pkgDescription;
+    description = "All-in-one tool for managing Nintendo Switch homebrew";
     homepage = "https://github.com/developersu/ns-usbloader";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ soupglasses ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "ns-usbloader";
   };
-}
+})
