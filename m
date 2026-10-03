From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for miscellaneous tools
Date: Sat, 03 Oct 2026 13:44:25 +0000
Message-ID: <569821.patch.9a87471cca0e@nixpkgs.nixlore.dev>
In-Reply-To: <569821@nixpkgs.nixlore.dev>
References: <569821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569821/commits/9a87471cca0e8f39985d03307e7be1e9bb024255
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/cubocore-packages/coretoppings/default.nix         | 4 ++--
 pkgs/by-name/ci/ciel/package.nix                            | 4 ++--
 pkgs/by-name/ig/igir/package.nix                            | 4 ++--
 pkgs/by-name/ip/ip2unix/package.nix                         | 4 ++--
 pkgs/by-name/ja/jai-jail/package.nix                        | 4 ++--
 .../libraries/science/astronomy/indilib/indi-3rdparty.nix   | 6 +++---
 6 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
index 1f4eb2dad51a..f11cc0a77af6 100644
--- a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
@@ -23,7 +23,7 @@
   gawk,
   polkit,
   libnotify,
-  systemd,
+  systemdLibs,
   xdg-utils,
   libcprime,
   libcsys,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     gawk
     polkit
     libnotify
-    systemd
+    systemdLibs
     xdg-utils
     libcprime
     libcsys
diff --git a/pkgs/by-name/ci/ciel/package.nix b/pkgs/by-name/ci/ciel/package.nix
index 4af1b04521b2..b7d701ee1b12 100644
--- a/pkgs/by-name/ci/ciel/package.nix
+++ b/pkgs/by-name/ci/ciel/package.nix
@@ -9,7 +9,7 @@
   openssl,
   pkg-config,
   rustPlatform,
-  systemd,
+  systemdLibs,
   xz,
   zlib,
 }:
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Therefore, bash is required for plugins to work.
   buildInputs = [
     bash
-    systemd
+    systemdLibs
     dbus
     openssl
     libssh2
diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
index 0c76734acbe6..5e01ca779d85 100644
--- a/pkgs/by-name/ig/igir/package.nix
+++ b/pkgs/by-name/ig/igir/package.nix
@@ -13,7 +13,7 @@
   libz,
   lz4,
   sdl2-compat,
-  systemd,
+  systemdLibs,
 }:
 
 buildNpmPackage rec {
@@ -43,7 +43,7 @@ buildNpmPackage rec {
     libz
     lz4
     sdl2-compat
-    systemd
+    systemdLibs
   ];
 
   # from lib/node_modules/igir/node_modules/@node-rs/crc32-linux-x64-musl/crc32.linux-x64-musl.node
diff --git a/pkgs/by-name/ip/ip2unix/package.nix b/pkgs/by-name/ip/ip2unix/package.nix
index 5476d8ad43e7..26c779888203 100644
--- a/pkgs/by-name/ip/ip2unix/package.nix
+++ b/pkgs/by-name/ip/ip2unix/package.nix
@@ -6,7 +6,7 @@
   ninja,
   pkg-config,
   yaml-cpp,
-  systemd,
+  systemdLibs,
   python313Packages,
   asciidoc,
   libxslt,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     docbook5
     python313Packages.pytest
     python313Packages.pytest-timeout
-    systemd
+    systemdLibs
   ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ mesonEmulatorHook ];
 
diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
index ba62001d368c..ed73cd73f14d 100644
--- a/pkgs/by-name/ja/jai-jail/package.nix
+++ b/pkgs/by-name/ja/jai-jail/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   pkg-config,
   pandoc,
-  systemd,
+  systemdLibs,
   util-linux,
   acl,
 }:
@@ -25,7 +25,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
     pandoc
-    systemd
+    systemdLibs
   ];
 
   strictDeps = true;
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index 1ec080945db4..ef8f358469f8 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -30,7 +30,7 @@
   ninja,
   nut,
   glib,
-  systemd,
+  systemdLibs,
   urjtag,
   gpsd,
   ffmpeg-headless,
@@ -211,7 +211,7 @@ let
     buildInputs = [
       (lib.getLib stdenv.cc.cc)
       libusb1
-      systemd
+      systemdLibs
       libdc1394
     ];
     nativeBuildInputs = lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
@@ -409,7 +409,7 @@ let
     buildInputs = [
       (lib.getLib stdenv.cc.cc)
       libusb1
-      systemd
+      systemdLibs
     ];
     nativeBuildInputs = lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
     meta = {
