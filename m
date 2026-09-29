From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] shairport-sync: allow disabling glib
Date: Tue, 29 Sep 2026 03:02:42 +0000
Message-ID: <568092.patch.129fe72b99b4@nixpkgs.nixlore.dev>
In-Reply-To: <568092@nixpkgs.nixlore.dev>
References: <568092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568092/commits/129fe72b99b405c3b727e327e51a10ef6d9954e9
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d28b75a8e7126243cb219de9dd1d0af4fde8d213)
---
 pkgs/by-name/sh/shairport-sync/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index 0bd0edc007fb..5ab0ef84481b 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -69,12 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-    # For glib we want the `dev` output for the same library we are
-    # also linking against, since pkgsHostTarget.glib.dev exposes
-    # some extra tools that are built for build->host execution.
-    # To achieve this, we coerce the output to a string to prevent
-    # mkDerivation's splicing logic from kicking in.
-    "${glib.dev}"
   ]
   ++ optionals enableAirplay2 [
     libplist.bin
@@ -105,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     libuuid
     ffmpeg
   ]
-  ++ optional stdenv.hostPlatform.isLinux glib;
+  ++ optional (enableDbus || enableMpris) glib;
 
   postPatch = lib.optionalString enableSessionBus ''
     sed -i -e 's/G_BUS_TYPE_SYSTEM/G_BUS_TYPE_SESSION/g' dbus-service.c
@@ -114,6 +108,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  preConfigure = lib.optionalString (enableDbus || enableMpris) ''
+    export PATH=${glib.dev}/bin:$PATH
+  '';
+
   configureFlags = [
     "--without-configfiles"
     "--sysconfdir=/etc"
