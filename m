From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxmark3: add withBluez option
Date: Wed, 02 Dec 2026 10:57:38 +0000
Message-ID: <596551.patch.6329c26d20b3@nixpkgs.nixlore.dev>
In-Reply-To: <596551@nixpkgs.nixlore.dev>
References: <596551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596551/commits/6329c26d20b390d0e8d5ff7bed56ec32aa53c475
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/proxmark3/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proxmark3/package.nix b/pkgs/by-name/pr/proxmark3/package.nix
index 31deb35a281d..ddc34bc0d718 100644
--- a/pkgs/by-name/pr/proxmark3/package.nix
+++ b/pkgs/by-name/pr/proxmark3/package.nix
@@ -19,6 +19,10 @@
   withPython ? true,
   python3,
   withBlueshark ? false,
+  # Link the client against BlueZ: needed by the Blueshark add-on, and on its
+  # own for the native BLE transport (`pm3 -p ble:<MAC>`) to a Proxmark5 with
+  # its battery/wireless module (hardwarePlatform = "PM5").
+  withBluez ? withBlueshark,
   bluez5,
   withGeneric ? false,
   withSmall ? false,
@@ -30,7 +34,8 @@
 let
   lua = lua5_2_compat;
 in
-assert withBlueshark -> stdenv.hostPlatform.isLinux;
+assert withBlueshark -> withBluez;
+assert withBluez -> stdenv.hostPlatform.isLinux;
 stdenv.mkDerivation (finalAttrs: {
   pname = "proxmark3";
   version = "4.23346";
@@ -72,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withGui libsForQt5.qtbase
   ++ lib.optional withPython python3
-  ++ lib.optional withBlueshark bluez5;
+  ++ lib.optional withBluez bluez5;
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
