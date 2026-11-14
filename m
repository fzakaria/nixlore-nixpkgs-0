From: "Celeste Clark" <cirrous@cirrous.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] intiface-central: use system aws-lc
Date: Sat, 14 Nov 2026 01:44:09 +0000
Message-ID: <587931.patch.377250c1049d@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/377250c1049d093da808fae406d71b3b7997b801
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #587523
---
 pkgs/by-name/in/intiface-central/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/intiface-central/package.nix b/pkgs/by-name/in/intiface-central/package.nix
index 258e1472cec2..a8f6436ace13 100644
--- a/pkgs/by-name/in/intiface-central/package.nix
+++ b/pkgs/by-name/in/intiface-central/package.nix
@@ -17,6 +17,7 @@
   writeText,
   pkg-config,
   dbus,
+  aws-lc,
 }:
 
 let
@@ -57,6 +58,7 @@ let
     buildInputs = [
       dbus
       udev
+      aws-lc
     ];
 
     passthru.libraryPath = "lib/librust_lib_intiface_central.so";
@@ -140,6 +142,7 @@ flutter347.buildFlutterApplication {
   buildInputs = [
     jdk
     udev
+    aws-lc
   ];
 
   env.ZLIB_ROOT = zlib-root;
