From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: systemdMinimal -> systemdLibs in buildInputs
Date: Sat, 14 Nov 2026 20:17:31 +0000
Message-ID: <588329.patch.b3d7460b123b@nixpkgs.nixlore.dev>
In-Reply-To: <588329@nixpkgs.nixlore.dev>
References: <588329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588329/commits/b3d7460b123bd4c01e6d7f01f68c2536192217d2
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace systemdMinimal with systemdLibs where this is obviously correct,
e.g. when systemdMinimal was only used in buildInputs.
---
 pkgs/by-name/co/conmon/package.nix                  | 6 +++---
 pkgs/by-name/co/coturn/package.nix                  | 6 +++---
 pkgs/by-name/cr/crun/package.nix                    | 4 ++--
 pkgs/by-name/eo/eos-installer/package.nix           | 4 ++--
 pkgs/by-name/ir/irqbalance/package.nix              | 6 +++---
 pkgs/by-name/kn/knot-resolver_5/package.nix         | 4 ++--
 pkgs/by-name/kn/knot-resolver_6/package.nix         | 4 ++--
 pkgs/by-name/li/libusbsio/package.nix               | 4 ++--
 pkgs/by-name/ns/nsd/package.nix                     | 6 +++---
 pkgs/by-name/op/openldap/package.nix                | 6 +++---
 pkgs/by-name/pi/picoscope/package.nix               | 4 ++--
 pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix | 4 ++--
 pkgs/by-name/wa/waybar/package.nix                  | 6 +++---
 pkgs/by-name/xd/xdg-desktop-portal/package.nix      | 4 ++--
 pkgs/by-name/zi/zigbee2mqtt/package.nix             | 6 +++---
 15 files changed, 37 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/co/conmon/package.nix b/pkgs/by-name/co/conmon/package.nix
index 441e9b4ac63e..9f45ad83903e 100644
--- a/pkgs/by-name/co/conmon/package.nix
+++ b/pkgs/by-name/co/conmon/package.nix
@@ -6,13 +6,13 @@
   glib,
   glibc,
   libseccomp,
-  systemdMinimal,
+  systemdLibs,
   nixosTests,
   versionCheckHook,
 }:
 
 let
-  withSystemd = lib.meta.availableOn stdenv.hostPlatform systemdMinimal;
+  withSystemd = lib.meta.availableOn stdenv.hostPlatform systemdLibs;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "conmon";
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     libseccomp
   ]
-  ++ lib.optional withSystemd systemdMinimal
+  ++ lib.optional withSystemd systemdLibs
   ++ lib.optionals (!stdenv.hostPlatform.isMusl) [
     glibc
     glibc.static
diff --git a/pkgs/by-name/co/coturn/package.nix b/pkgs/by-name/co/coturn/package.nix
index d34beffc3fe2..a3a349239bbb 100644
--- a/pkgs/by-name/co/coturn/package.nix
+++ b/pkgs/by-name/co/coturn/package.nix
@@ -8,7 +8,7 @@
   libmicrohttpd,
   sqlite,
   nixosTests,
-  systemdMinimal,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,8 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     libmicrohttpd
     sqlite.dev
   ]
-  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdMinimal) [
-    systemdMinimal
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdLibs) [
+    systemdLibs
   ];
 
   patches = [
diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
index 991c963d112a..392dfd4a80c2 100644
--- a/pkgs/by-name/cr/crun/package.nix
+++ b/pkgs/by-name/cr/crun/package.nix
@@ -11,7 +11,7 @@
   libkrun-sev,
   libseccomp,
   python3,
-  systemdMinimal,
+  systemdLibs,
   nixosTests,
   criu,
   versionCheckHook,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     json_c
     libcap
     libseccomp
-    systemdMinimal
+    systemdLibs
   ]
   ++ lib.optionals withLibkrun [
     libkrun
diff --git a/pkgs/by-name/eo/eos-installer/package.nix b/pkgs/by-name/eo/eos-installer/package.nix
index 7b3fa20efef0..40c2e7774380 100644
--- a/pkgs/by-name/eo/eos-installer/package.nix
+++ b/pkgs/by-name/eo/eos-installer/package.nix
@@ -12,7 +12,7 @@
   gnome-desktop,
   gnupg,
   gtk3,
-  systemdMinimal,
+  systemdLibs,
   udisks,
   xz,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gnome-desktop
     gtk3
-    systemdMinimal
+    systemdLibs
     udisks
     xz
   ];
diff --git a/pkgs/by-name/ir/irqbalance/package.nix b/pkgs/by-name/ir/irqbalance/package.nix
index 4e84a7c57b98..3d0105832c48 100644
--- a/pkgs/by-name/ir/irqbalance/package.nix
+++ b/pkgs/by-name/ir/irqbalance/package.nix
@@ -7,8 +7,8 @@
   glib,
   ncurses,
   libcap_ng,
-  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
-  systemdMinimal,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   nixosTests,
 }:
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcap_ng
   ]
   ++ (lib.optionals enableSystemd [
-    systemdMinimal
+    systemdLibs
   ]);
 
   configureFlags = lib.optionals enableSystemd [
diff --git a/pkgs/by-name/kn/knot-resolver_5/package.nix b/pkgs/by-name/kn/knot-resolver_5/package.nix
index fd930cdc0e29..1866d44a8f02 100644
--- a/pkgs/by-name/kn/knot-resolver_5/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_5/package.nix
@@ -15,7 +15,7 @@
   gnutls,
   lmdb,
   jemalloc,
-  systemdMinimal,
+  systemdLibs,
   libcap_ng,
   dns-root-data,
   nghttp2, # optionals, in principle
@@ -96,7 +96,7 @@ let
     ## the rest are optional dependencies
     ++ optionals stdenv.hostPlatform.isLinux [
       # lib
-      systemdMinimal
+      systemdLibs
       libcap_ng
     ]
     ++ [
diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
index e9e5d5e8b738..34f5cf64a20c 100644
--- a/pkgs/by-name/kn/knot-resolver_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_6/package.nix
@@ -17,7 +17,7 @@
   lmdb,
   # optionals, in principle
   jemalloc,
-  systemdMinimal,
+  systemdLibs,
   libcap_ng,
   dns-root-data,
   nghttp2,
@@ -88,7 +88,7 @@ let
     ## the rest are optional dependencies
     ++ optionals stdenv.hostPlatform.isLinux [
       # lib
-      systemdMinimal
+      systemdLibs
       libcap_ng
     ]
     ++ [
diff --git a/pkgs/by-name/li/libusbsio/package.nix b/pkgs/by-name/li/libusbsio/package.nix
index 99af3eec1a9f..bd2b20051bf8 100644
--- a/pkgs/by-name/li/libusbsio/package.nix
+++ b/pkgs/by-name/li/libusbsio/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   fixDarwinDylibNames,
   libusb1,
-  systemdMinimal,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
 
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    systemdMinimal # libudev
+    systemdLibs # libudev
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
index 2486c61e50fa..0f4aef91ddc6 100644
--- a/pkgs/by-name/ns/nsd/package.nix
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -9,7 +9,7 @@
   pkg-config,
   protobuf,
   protobufc,
-  systemdMinimal,
+  systemdLibs,
   nixosTests,
   config,
   # set default options for config values
@@ -27,7 +27,7 @@
   rrtypes ? config.nsd.rrtypes or false,
   zoneStats ? config.nsd.zoneStats or false,
   withDnstap ? true,
-  withSystemd ? config.nsd.withSystemd or (lib.meta.availableOn stdenv.hostPlatform systemdMinimal),
+  withSystemd ? config.nsd.withSystemd or (lib.meta.availableOn stdenv.hostPlatform systemdLibs),
   configFile ? config.nsd.configFile or "/etc/nsd/nsd.conf",
 }:
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libevent
     openssl
   ]
-  ++ lib.optionals withSystemd [ systemdMinimal ]
+  ++ lib.optionals withSystemd [ systemdLibs ]
   ++ lib.optionals withDnstap [
     fstrm
     # NSD links against libprotobuf-c, it's not just a build-time dependency.
diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index df6e76264902..0b005cc40383 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -9,12 +9,12 @@
   libsodium,
   libtool,
   openssl,
-  systemdMinimal,
+  systemdLibs,
   libxcrypt,
 
   # options
   withModules ? !stdenv.hostPlatform.isStatic,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 
   # passthru
   nixosTests,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsodium
   ]
   ++ lib.optionals withSystemd [
-    systemdMinimal
+    systemdLibs
   ];
 
   preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
diff --git a/pkgs/by-name/pi/picoscope/package.nix b/pkgs/by-name/pi/picoscope/package.nix
index cfb7551e2aa5..e4c7a4484b08 100644
--- a/pkgs/by-name/pi/picoscope/package.nix
+++ b/pkgs/by-name/pi/picoscope/package.nix
@@ -14,7 +14,7 @@
   openssl,
   patchelf,
   stdenv,
-  systemdMinimal,
+  systemdLibs,
   onetbb,
   wrapGAppsHook3,
   writeTextDir,
@@ -36,7 +36,7 @@ let
     libusb1
     openssl
     stdenv.cc.cc.lib
-    systemdMinimal
+    systemdLibs
     onetbb
   ];
 
diff --git a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
index 16b76d59d44f..cadce052be52 100644
--- a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
+++ b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
   pkg-config,
   stdenv,
-  systemdMinimal,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libpulseaudio
-    systemdMinimal
+    systemdLibs
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index 1acb65273987..0a50babfcef2 100644
--- a/pkgs/by-name/wa/waybar/package.nix
+++ b/pkgs/by-name/wa/waybar/package.nix
@@ -36,7 +36,7 @@
   scdoc,
   sndio,
   spdlog,
-  systemdMinimal,
+  systemdLibs,
   udev,
   upower,
   versionCheckHook,
@@ -62,7 +62,7 @@
   rfkillSupport ? true,
   runTests ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   sndioSupport ? true,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   traySupport ? true,
   udevSupport ? true,
   umbrielSupport ? true,
@@ -150,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional nlSupport libnl
   ++ lib.optional pulseSupport libpulseaudio
   ++ lib.optional sndioSupport sndio
-  ++ lib.optional systemdSupport systemdMinimal
+  ++ lib.optional systemdSupport systemdLibs
   ++ lib.optional traySupport libdbusmenu-gtk3
   ++ lib.optional udevSupport udev
   ++ lib.optional upowerSupport upower
diff --git a/pkgs/by-name/xd/xdg-desktop-portal/package.nix b/pkgs/by-name/xd/xdg-desktop-portal/package.nix
index 04cf5343259d..46363f4e905b 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal/package.nix
@@ -6,7 +6,7 @@
   fuse3,
   bubblewrap,
   docutils,
-  systemdMinimal,
+  systemdLibs,
   geoclue2,
   glib,
   gsettings-desktop-schemas,
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     geoclue2
   ]
   ++ lib.optionals enableSystemd [
-    systemdMinimal # libsystemd
+    systemdLibs # libsystemd
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/by-name/zi/zigbee2mqtt/package.nix b/pkgs/by-name/zi/zigbee2mqtt/package.nix
index 9c9c41fa2af6..8607f9575524 100644
--- a/pkgs/by-name/zi/zigbee2mqtt/package.nix
+++ b/pkgs/by-name/zi/zigbee2mqtt/package.nix
@@ -7,10 +7,10 @@
   pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
-  systemdMinimal,
+  systemdLibs,
   nixosTests,
   nix-update-script,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zigbee2mqtt";
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = lib.optionals withSystemd [
-    systemdMinimal
+    systemdLibs
   ];
 
   buildPhase = ''
