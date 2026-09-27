From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libpkgconf: build with meson
Date: Sun, 27 Sep 2026 00:28:52 +0000
Message-ID: <567296.patch.0ba7cee0799f@nixpkgs.nixlore.dev>
In-Reply-To: <567296@nixpkgs.nixlore.dev>
References: <567296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567296/commits/0ba7cee0799f12f518386aa82369257fc9569daa
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the autotools-based build system is deprecated as of the 3.0 release,
and is slated for removal in the 3.1 release.

https://github.com/pkgconf/pkgconf/blob/fcab40f51baaf84463e7b15ac51770b82e604907/NEWS#L7-L12
---
 pkgs/by-name/li/libpkgconf/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
index 9cd2b0d80369..8765b41a3875 100644
--- a/pkgs/by-name/li/libpkgconf/package.nix
+++ b/pkgs/by-name/li/libpkgconf/package.nix
@@ -2,12 +2,10 @@
   lib,
   stdenv,
   fetchurl,
-  autoconf,
-  automake,
-  libtool,
+  meson,
+  ninja,
   removeReferencesTo,
   gitUpdater,
-  autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,15 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    automake
-    autoconf
-    libtool
+    meson
+    ninja
     removeReferencesTo
-    autoreconfHook
   ];
 
-  enableParallelBuilding = true;
-
   # Debian has outputs like these too
   # (https://packages.debian.org/source/bullseye/pkgconf), so it is safe to
   # remove those references
