From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluej: 5.2.0 -> 5.5.0, change source url
Date: Tue, 02 Sep 2025 10:37:42 +0000
Message-ID: <439499.patch.1853645b1939@nixpkgs.nixlore.dev>
In-Reply-To: <439499@nixpkgs.nixlore.dev>
References: <439499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439499/commits/1853645b193927808c6961e54daebb683df33db0
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluej/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/bl/bluej/package.nix b/pkgs/by-name/bl/bluej/package.nix
index 7d71ce926e62..e5bb1a6069ec 100644
--- a/pkgs/by-name/bl/bluej/package.nix
+++ b/pkgs/by-name/bl/bluej/package.nix
@@ -2,30 +2,28 @@
   lib,
   stdenv,
   fetchurl,
-  openjdk17,
-  openjfx17,
+  openjdk21,
+  openjfx21,
   glib,
   dpkg,
   wrapGAppsHook3,
 }:
 let
-  openjdk = openjdk17.override {
+  openjdk = openjdk21.override {
     enableJavaFX = true;
-    openjfx_jdk = openjfx17.override { withWebKit = true; };
+    openjfx_jdk = openjfx21.override { withWebKit = true; };
   };
 in
 stdenv.mkDerivation rec {
   pname = "bluej";
-  version = "5.2.0";
+  version = "5.5.0";
 
   src = fetchurl {
     # We use the deb here. First instinct might be to go for the "generic" JAR
     # download, but that is actually a graphical installer that is much harder
     # to unpack than the deb.
-    url = "https://www.bluej.org/download/files/BlueJ-linux-${
-      builtins.replaceStrings [ "." ] [ "" ] version
-    }.deb";
-    sha256 = "sha256-sOT86opMa9ytxJlfURIsD06HiP+j+oz3lQ0DqmLV1wE=";
+    url = "https://github.com/k-pet-group/BlueJ-Greenfoot/releases/download/BLUEJ-RELEASE-${version}/BlueJ-linux-x64-${version}.deb";
+    sha256 = "sha256-wGAwGvMHBb0jHq83ZV6wGYzjvcqqIoOTwJYiAD9aSgI=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +41,6 @@ stdenv.mkDerivation rec {
     cp -r usr/* $out
 
     rm -r $out/share/bluej/jdk
-    rm -r $out/share/bluej/javafx
     rm -r $out/share/bluej/javafx-*.jar
 
     makeWrapper ${openjdk}/bin/java $out/bin/bluej \
