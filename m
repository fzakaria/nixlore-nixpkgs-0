From: =?utf-8?q?Malte_Schr=C3=B6der?= <malte.schroeder@tnxip.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] winbox4: 4.0beta44 -> 4.0rc3
Date: Mon, 16 Feb 2026 12:13:16 +0000
Message-ID: <491013.patch.fe4903866abc@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/fe4903866abca533c2836c088940f4ac287a67ef
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89459a86a1637c3a1416580a7c42787dcf672768)
---
 pkgs/by-name/wi/winbox4/build-from-zip.nix | 2 ++
 pkgs/by-name/wi/winbox4/package.nix        | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/winbox4/build-from-zip.nix b/pkgs/by-name/wi/winbox4/build-from-zip.nix
index 2511666ef38f..fbc81d82b267 100644
--- a/pkgs/by-name/wi/winbox4/build-from-zip.nix
+++ b/pkgs/by-name/wi/winbox4/build-from-zip.nix
@@ -17,6 +17,7 @@
   writeShellApplication,
   xorg,
   zlib,
+  dbus,
   metaCommon ? { },
 }:
 
@@ -50,6 +51,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     xorg.xcbutilrenderutil
     xorg.xcbutilwm
     zlib
+    dbus
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
index bc787fd3cd2e..c9ff3ab8142e 100644
--- a/pkgs/by-name/wi/winbox4/package.nix
+++ b/pkgs/by-name/wi/winbox4/package.nix
@@ -5,7 +5,7 @@
 }:
 let
   pname = "winbox";
-  version = "4.0beta44";
+  version = "4.0rc3";
 
   metaCommon = {
     description = "Graphical configuration utility for RouterOS-based devices";
@@ -23,13 +23,13 @@ let
   x86_64-zip = callPackage ./build-from-zip.nix {
     inherit pname version metaCommon;
 
-    hash = "sha256-LPq7KPOj59NUhoQCxpAVW8qbjXJGxRw8fRJT7/qDtZM=";
+    hash = "sha256-BbdKrGMfHhm9DHCmQwfZhsjpJXamNYJ4Mh4z/fwDFlM=";
   };
 
   x86_64-dmg = callPackage ./build-from-dmg.nix {
     inherit pname version metaCommon;
 
-    hash = "sha256-96lb8a70dmqieKn5Nr61sZg/aVDLz0sY64sfN83rU+0=";
+    hash = "sha256-KBKl4KAOeXlZIW5NtFV2k/yf6Evbwf02viX4Z73Jub8=";
   };
 in
 (if stdenvNoCC.hostPlatform.isDarwin then x86_64-dmg else x86_64-zip).overrideAttrs (oldAttrs: {
