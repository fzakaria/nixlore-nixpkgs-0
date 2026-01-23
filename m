From: "Qubic" <77882752+AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libsigrok: 0.5.2-unstable-2024-10-20 -> 0.6.0-unstable-2025-11-20
Date: Fri, 23 Jan 2026 20:20:31 +0000
Message-ID: <483165.patch.de4a2e872398@nixpkgs.nixlore.dev>
In-Reply-To: <483165@nixpkgs.nixlore.dev>
References: <483165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483165/commits/de4a2e872398dc9b44ed1c3c8794a544ccab47d0
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsigrok/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libsigrok/package.nix b/pkgs/by-name/li/libsigrok/package.nix
index 88a30b609e2b..5b8a9dbf62e9 100644
--- a/pkgs/by-name/li/libsigrok/package.nix
+++ b/pkgs/by-name/li/libsigrok/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchgit,
   autoreconfHook,
   pkg-config,
   libzip,
@@ -17,16 +16,16 @@
   libieee1284,
   bluez,
   sigrok-firmware-fx2lafw,
+  fetchgit,
 }:
-
 stdenv.mkDerivation {
   pname = "libsigrok";
-  version = "0.5.2-unstable-2024-10-20";
+  version = "0.6.0-unstable-2025-11-20";
 
   src = fetchgit {
     url = "git://sigrok.org/libsigrok";
-    rev = "f06f788118191d19fdbbb37046d3bd5cec91adb1";
-    hash = "sha256-8aco5tymkCJ6ya1hyp2ODrz+dlXvZmcYoo4o9YC6D6o=";
+    rev = "0bc2487778e660f4d3116729b6f4aee2b1996bb0";
+    hash = "sha256-j79Wx5FFFKptcwtIjQ0Cvtzl46lnow6bExpMNzI8KlM=";
   };
 
   enableParallelBuilding = true;
@@ -76,6 +75,11 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Core library of the sigrok signal analysis software suite";
+    longDescription = "
+      Core library of the sigrok signal analysis software suite
+
+      Please note that if you are using slogic devices you must overlay libsigrok-sipeed as this library for your device to work
+    ";
     homepage = "https://sigrok.org/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
