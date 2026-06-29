From: "Boldi Koller" <boldi.koller@wtss.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbvisualizer: 25.3.3 -> 26.1.3
Date: Mon, 29 Jun 2026 13:50:15 +0000
Message-ID: <536664.patch.5fb0e7f76d60@nixpkgs.nixlore.dev>
In-Reply-To: <536664@nixpkgs.nixlore.dev>
References: <536664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536664/commits/5fb0e7f76d60ea4f1fb9c629d36d15fa39a01436
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbvisualizer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
index c93af60e6840..ef85fe0f13ac 100644
--- a/pkgs/by-name/db/dbvisualizer/package.nix
+++ b/pkgs/by-name/db/dbvisualizer/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   makeDesktopItem,
   makeWrapper,
-  openjdk17,
+  openjdk25,
   stdenv,
 }:
 
@@ -19,7 +19,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "25.3.3";
+  version = "26.1.3";
 
   src =
     let
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     in
     fetchurl {
       url = "https://www.dbvis.com/product_download/dbvis-${finalAttrs.version}/media/dbvis_linux_${underscoreVersion}.tar.gz";
-      hash = "sha256-rvS2NczwmT1+/JIfpLI518I0/2AaIJEQAOwmKUK2FQs=";
+      hash = "sha256-ifD6pNWsw0n+aiPvQXG0pjNp/NMIAbr+bxzzntDahhs=";
     };
 
   strictDeps = true;
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       $out/share/icons/hicolor/128x128/apps/dbvisualizer.png
 
     ln -s $out/dbvis $out/bin/
-    wrapProgram $out/bin/dbvis --set INSTALL4J_JAVA_HOME ${openjdk17}
+    wrapProgram $out/bin/dbvis --set INSTALL4J_JAVA_HOME ${openjdk25}
 
     runHook postInstall
   '';
