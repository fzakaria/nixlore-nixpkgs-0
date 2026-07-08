From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spideroak: 7.5.0 -> 7.5.2
Date: Wed, 08 Jul 2026 12:48:36 +0000
Message-ID: <539596.patch.baf7a394da24@nixpkgs.nixlore.dev>
In-Reply-To: <539596@nixpkgs.nixlore.dev>
References: <539596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539596/commits/baf7a394da2489b2856ea06b7cf9e2ce6d6b1a7b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://spideroak.support/hc/en-us/articles/36091792308763-One-Backup-7-5-2-Release-Notes-2025-04-16
---
 pkgs/by-name/sp/spideroak/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spideroak/package.nix b/pkgs/by-name/sp/spideroak/package.nix
index 3b1a1ae00413..0393d819c12e 100644
--- a/pkgs/by-name/sp/spideroak/package.nix
+++ b/pkgs/by-name/sp/spideroak/package.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  sha256 = "6d6ca2b383bcc81af1217c696eb77864a2b6db7428f4b5bde5b5913ce705eec5";
+  hash = "sha256-L9AF5gOmvbN+Ur1k0oIjJJT15RZvWA7mhDgveVowu7E=";
 
   ldpath = lib.makeLibraryPath [
     fontconfig
@@ -30,7 +30,7 @@ let
     zlib
   ];
 
-  version = "7.5.0";
+  version = "7.5.2";
 
 in
 stdenv.mkDerivation {
@@ -38,9 +38,9 @@ stdenv.mkDerivation {
   inherit version;
 
   src = fetchurl {
-    name = "SpiderOakONE-${version}-slack_tar_x64.tgz";
-    url = "https://spideroak-releases.s3.us-east-2.amazonaws.com/SpiderOakONE-${version}-slack_tar_x64.tgz";
-    inherit sha256;
+    name = "SpiderOakONE-${version}-x86_64-1.tgz";
+    url = "https://spideroak-releases.s3.us-east-2.amazonaws.com/SpiderOakONE-${version}-x86_64-1.tgz";
+    inherit hash;
   };
 
   sourceRoot = ".";
@@ -48,6 +48,8 @@ stdenv.mkDerivation {
   unpackCmd = "tar -xzf $curSrc";
 
   installPhase = ''
+    runHook preInstall
+
     mkdir "$out"
     cp -r "./"* "$out"
     mkdir "$out/bin"
@@ -66,6 +68,8 @@ stdenv.mkDerivation {
       --set SpiderOak_EXEC_SCRIPT $out/bin/spideroak
 
     sed -i 's/^Exec=.*/Exec=spideroak/' $out/share/applications/SpiderOakONE.desktop
+
+    runHook postInstall
   '';
 
   nativeBuildInputs = [
@@ -80,5 +84,6 @@ stdenv.mkDerivation {
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
     mainProgram = "spideroak";
+    maintainers = [ ];
   };
 }
