From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtorrent: make updateScript update both this package and libtorrent-rakshasa
Date: Tue, 31 Mar 2026 19:56:25 +0000
Message-ID: <505437.patch.d65016f5a492@nixpkgs.nixlore.dev>
In-Reply-To: <505437@nixpkgs.nixlore.dev>
References: <505437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505437/commits/d65016f5a492efbefb00d8f7dd834d6bbfbe1370
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is common for newer versions of rtorrent to depend in newer versions
of libtorrent-rakshasa to be built. So updating them separately
sometimes works, sometimes it doesn't and need some intervention until
someone goes and updates both.

Using _experimental-update-script-combinators to update both packages at
the same time should avoid this issue in future.
---
 pkgs/by-name/li/libtorrent-rakshasa/package.nix | 3 ---
 pkgs/by-name/rt/rtorrent/package.nix            | 8 ++++++--
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent-rakshasa/package.nix b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
index 188057403354..12e647f35c8a 100644
--- a/pkgs/by-name/li/libtorrent-rakshasa/package.nix
+++ b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
@@ -6,7 +6,6 @@
   curl,
   fetchFromGitHub,
   lib,
-  nix-update-script,
   openssl,
   pkg-config,
   stdenv,
@@ -38,8 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--enable-aligned=yes" ];
 
-  passthru.updateScript = nix-update-script { };
-
   enableParallelBuilding = true;
 
   meta = {
diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 64d4ad957caf..142797ada3da 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -1,4 +1,5 @@
 {
+  _experimental-update-script-combinators,
   autoreconfHook,
   cppunit,
   curl,
@@ -9,8 +10,8 @@
   libtorrent-rakshasa,
   lua5_4_compat,
   ncurses,
-  nixosTests,
   nix-update-script,
+  nixosTests,
   openssl,
   pkg-config,
   stdenv,
@@ -72,7 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     inherit libtorrent-rakshasa;
     tests = { inherit (nixosTests) rtorrent; };
-    updateScript = nix-update-script { };
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script { attrPath = "libtorrent-rakshasa"; })
+      (nix-update-script { })
+    ];
   };
 
   meta = {
