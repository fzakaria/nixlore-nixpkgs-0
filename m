From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] jibri: 8.0-183-g7b406bf -> 8.0-205-g206e038
Date: Fri, 28 Aug 2026 21:18:07 +0000
Message-ID: <557515.patch.f5c6dd755782@nixpkgs.nixlore.dev>
In-Reply-To: <557515@nixpkgs.nixlore.dev>
References: <557515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557515/commits/f5c6dd755782b55dab76ba0d2092958319b7d86c
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/jibri/default.nix | 2 +-
 pkgs/by-name/ji/jibri/package.nix                   | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
index 861a6713b017..33e4435397f0 100644
--- a/nixos/modules/services/networking/jibri/default.nix
+++ b/nixos/modules/services/networking/jibri/default.nix
@@ -405,7 +405,7 @@ in
           '') cfg.xmppEnvironments
         ))
         + ''
-          ${pkgs.jdk11_headless}/bin/java -Djava.util.logging.config.file=${./logging.properties-journal} -Dconfig.file=${configFile} -jar ${pkgs.jibri}/opt/jitsi/jibri/jibri.jar --config /var/lib/jibri/jibri.json
+          ${getExe pkgs.jdk17_headless} -Dwebdriver.chrome.driver=${getExe pkgs.chromedriver} -Djava.util.logging.config.file=${./logging.properties-journal} -Dconfig.file=${configFile} -jar ${pkgs.jibri}/opt/jitsi/jibri/jibri.jar --config /var/lib/jibri/jibri.json
         '';
 
       environment.HOME = "/var/lib/jibri";
diff --git a/pkgs/by-name/ji/jibri/package.nix b/pkgs/by-name/ji/jibri/package.nix
index ba3cc6aed3ab..67c1a201bde4 100644
--- a/pkgs/by-name/ji/jibri/package.nix
+++ b/pkgs/by-name/ji/jibri/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   dpkg,
-  jdk11_headless,
+  jdk17_headless,
   makeWrapper,
   writeText,
   xorg-server,
@@ -24,10 +24,10 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jibri";
-  version = "8.0-183-g7b406bf";
+  version = "8.0-205-g206e038";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jibri_${finalAttrs.version}-1_all.deb";
-    sha256 = "QF7BkLizAsEzjC6PdTyPFAFf82AzukTnxHxLHyz5Kco=";
+    hash = "sha256-DJyBNjCgesg0P1SSU8mi3vVN9TK5sU/eLS1PLzEsIRE=";
   };
 
   dontBuild = true;
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     cat '${xorgModulePaths}' >> $out/etc/jitsi/jibri/xorg-video-dummy.conf
 
-    makeWrapper ${jdk11_headless}/bin/java $out/bin/jibri --add-flags "-jar $out/opt/jitsi/jibri/jibri.jar"
+    makeWrapper ${lib.getExe jdk17_headless} $out/bin/jibri --add-flags "-jar $out/opt/jitsi/jibri/jibri.jar"
 
     runHook postInstall
   '';
