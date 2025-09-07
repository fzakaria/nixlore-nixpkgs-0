From: =?utf-8?q?Baran_=C4=B0=C5=9Fcanl=C4=B1?= <baraniscanli@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pied: add and update dependencies
Date: Sun, 07 Sep 2025 11:10:04 +0000
Message-ID: <440885.patch.5d05f53713aa@nixpkgs.nixlore.dev>
In-Reply-To: <440885@nixpkgs.nixlore.dev>
References: <440885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440885/commits/5d05f53713aa7deb5001ffdc2856aa644d2ad1eb
X-GitHub-Login: biscanli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pied/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
index 7c61cc369b26..ac043dd730d9 100644
--- a/pkgs/by-name/pi/pied/package.nix
+++ b/pkgs/by-name/pi/pied/package.nix
@@ -3,8 +3,10 @@
   fetchFromGitHub,
   flutter327,
   gst_all_1,
+  killall,
+  piper-tts,
+  makeBinaryWrapper,
 }:
-
 flutter327.buildFlutterApplication rec {
   pname = "pied";
   version = "0.3.0";
@@ -21,6 +23,8 @@ flutter327.buildFlutterApplication rec {
 
   strictDeps = true;
 
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
   buildInputs = [
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
@@ -30,6 +34,12 @@ flutter327.buildFlutterApplication rec {
   postInstall = ''
     install -D flatpak/com.mikeasoft.pied.desktop -t $out/share/applications
     install -D flatpak/com.mikeasoft.pied.png -t $out/share/pixmaps
+    wrapProgram $out/bin/pied --prefix PATH : ${
+      lib.makeBinPath [
+        killall
+        piper-tts
+      ]
+    }
   '';
 
   meta = {
