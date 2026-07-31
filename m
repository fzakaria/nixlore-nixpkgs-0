From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epkowa: remove dependency on gtk2
Date: Fri, 31 Jul 2026 10:35:42 +0000
Message-ID: <547709.patch.729bb7f54521@nixpkgs.nixlore.dev>
In-Reply-To: <547709@nixpkgs.nixlore.dev>
References: <547709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547709/commits/729bb7f54521e5cdac0fc275db2c2c6f351af0a1
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rationale: #410814

gtk was needed for a custom sane frontend which we were already not
building. However the configure script really really wants gtk. So gtk
presence is faked.
---
 pkgs/by-name/ep/epkowa/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/epkowa/package.nix b/pkgs/by-name/ep/epkowa/package.nix
index 8a994baa8cd2..7d6a59a9f96c 100644
--- a/pkgs/by-name/ep/epkowa/package.nix
+++ b/pkgs/by-name/ep/epkowa/package.nix
@@ -8,7 +8,6 @@
   symlinkJoin,
   pkg-config,
   libtool,
-  gtk2,
   libxml2,
   libxslt,
   libusb-compat-0_1,
@@ -70,7 +69,6 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
   buildInputs = [
-    gtk2
     libxml2
     libusb-compat-0_1
     sane-backends
@@ -95,10 +93,22 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--enable-dependency-reduction"
     "--disable-frontend"
+    "--disable-gimp"
     # fix build with gcc 15
     "CFLAGS=-std=gnu17"
   ];
 
+  preConfigure = ''
+    mkdir pkg-config
+    cat > pkg-config/gtk+-2.0.pc << EOF
+    Name: GTK+
+    Version: 2.24.thisisfake
+    Description: gtk is only needed for the frontend, which we do not build, but the configure script really insists on having gtk
+    EOF
+    export PKG_CONFIG_PATH="$PKG_CONFIG_PATH:$(readlink -f pkg-config)"
+    $PKG_CONFIG --cflags gtk+-2.0 --debug
+  '';
+
   postConfigure = ''
     echo '#define NIX_ESCI_PREFIX "'${fwdir}'"' >> config.h
   '';
