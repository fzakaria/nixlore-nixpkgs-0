From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for desktop and administration tools
Date: Sat, 03 Oct 2026 13:44:20 +0000
Message-ID: <569820.patch.b1e019f9bf4d@nixpkgs.nixlore.dev>
In-Reply-To: <569820@nixpkgs.nixlore.dev>
References: <569820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569820/commits/b1e019f9bf4d9d07f8248da59abe5c23e7f1a914
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ananicy-cpp/package.nix                | 4 ++--
 pkgs/by-name/ap/appgate-sdp/package.nix                | 4 ++--
 pkgs/by-name/bu/budgie-session/package.nix             | 4 ++--
 pkgs/by-name/cl/clevis/package.nix                     | 4 ++--
 pkgs/by-name/fc/fcgiwrap/package.nix                   | 6 +++---
 pkgs/by-name/in/intune-portal/package.nix              | 4 ++--
 pkgs/by-name/ke/keybase-gui/package.nix                | 4 ++--
 pkgs/by-name/li/liblogging/package.nix                 | 6 +++---
 pkgs/by-name/li/libvncserver/package.nix               | 6 +++---
 pkgs/by-name/ne/netplan/package.nix                    | 4 ++--
 pkgs/by-name/od/oddjob/package.nix                     | 4 ++--
 pkgs/by-name/of/ofono/package.nix                      | 4 ++--
 pkgs/by-name/on/onedrive/package.nix                   | 6 +++---
 pkgs/by-name/pl/plocate/package.nix                    | 6 +++---
 pkgs/by-name/rp/rpm/package.nix                        | 4 ++--
 pkgs/by-name/ru/runapp/package.nix                     | 4 ++--
 pkgs/by-name/si/sideswap/libsideswap-client.nix        | 4 ++--
 pkgs/by-name/ta/tana/package.nix                       | 4 ++--
 pkgs/by-name/we/wemeet/package.nix                     | 4 ++--
 pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix | 4 ++--
 pkgs/by-name/xr/xrdp/package.nix                       | 4 ++--
 pkgs/by-name/xr/xrootd/package.nix                     | 4 ++--
 pkgs/desktops/enlightenment/efl/default.nix            | 4 ++--
 23 files changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/an/ananicy-cpp/package.nix b/pkgs/by-name/an/ananicy-cpp/package.nix
index 4d0d9b9aa8eb..c53c8915582b 100644
--- a/pkgs/by-name/an/ananicy-cpp/package.nix
+++ b/pkgs/by-name/an/ananicy-cpp/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   spdlog,
   nlohmann_json,
-  systemd,
+  systemdLibs,
   libbpf,
   elfutils,
   bpftools,
@@ -51,7 +51,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     pcre2
     spdlog
     nlohmann_json
-    systemd
+    systemdLibs
     zlib
   ]
   ++ lib.optionals withBpf [
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index 8274d3b9cba5..9da2c89611e2 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -34,7 +34,7 @@
   pango,
   python3,
   stdenv,
-  systemd,
+  systemdLibs,
   xdg-utils,
   libxtst,
   libxscrnsaver,
@@ -80,7 +80,7 @@ let
     openssl
     pango
     stdenv.cc.cc
-    systemd
+    systemdLibs
     libx11
     libxscrnsaver
     libxcomposite
diff --git a/pkgs/by-name/bu/budgie-session/package.nix b/pkgs/by-name/bu/budgie-session/package.nix
index 6fb2af98a784..d4fb222ec54a 100644
--- a/pkgs/by-name/bu/budgie-session/package.nix
+++ b/pkgs/by-name/bu/budgie-session/package.nix
@@ -23,7 +23,7 @@
   gettext,
   makeWrapper,
   nix-update-script,
-  systemd,
+  systemdLibs,
   xtrans,
   libepoxy,
   bash,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     adwaita-icon-theme
     gnome-settings-daemon
     gsettings-desktop-schemas
-    systemd
+    systemdLibs
     libepoxy
   ];
 
diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index 9c92fbb792eb..7423ad132d7f 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -18,7 +18,7 @@
   nixosTests,
   pkg-config,
   stdenv,
-  systemd,
+  systemdLibs,
   tpm2-tools,
 }:
 
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     jose
     libpwquality
     luksmeta
-    systemd
+    systemdLibs
     tpm2-tools
   ];
 
diff --git a/pkgs/by-name/fc/fcgiwrap/package.nix b/pkgs/by-name/fc/fcgiwrap/package.nix
index e2be9fa2ae5a..5b2912abf893 100644
--- a/pkgs/by-name/fc/fcgiwrap/package.nix
+++ b/pkgs/by-name/fc/fcgiwrap/package.nix
@@ -2,8 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  systemd,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemdLibs,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   fcgi,
   autoreconfHook,
   pkg-config,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
   ];
-  buildInputs = lib.optionals systemdSupport [ systemd ] ++ [
+  buildInputs = lib.optionals systemdSupport [ systemdLibs ] ++ [
     fcgi
   ];
 
diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index 92e9c8f10af0..7e274ddcb2a1 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -16,7 +16,7 @@
   glib,
   sqlite,
   zlib,
-  systemd,
+  systemdLibs,
   pam,
   p11-kit,
   dbus,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
           p11-kit
           sqlite
           zlib
-          systemd
+          systemdLibs
           dbus
         ];
         pam = lib.makeLibraryPath [ pam ];
diff --git a/pkgs/by-name/ke/keybase-gui/package.nix b/pkgs/by-name/ke/keybase-gui/package.nix
index e4bb751ec300..c5664a7ba50a 100644
--- a/pkgs/by-name/ke/keybase-gui/package.nix
+++ b/pkgs/by-name/ke/keybase-gui/package.nix
@@ -21,7 +21,7 @@
   nspr,
   nss,
   pango,
-  systemd,
+  systemdLibs,
   libxtst,
   libxscrnsaver,
   libxrender,
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     nspr
     nss
     pango
-    systemd
+    systemdLibs
     libx11
     libxscrnsaver
     libxcomposite
diff --git a/pkgs/by-name/li/liblogging/package.nix b/pkgs/by-name/li/liblogging/package.nix
index fe43ffa83637..aea9004f8da0 100644
--- a/pkgs/by-name/li/liblogging/package.nix
+++ b/pkgs/by-name/li/liblogging/package.nix
@@ -3,8 +3,8 @@
   stdenv,
   fetchurl,
   pkg-config,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = lib.optionals withSystemd [ systemd ];
+  buildInputs = lib.optionals withSystemd [ systemdLibs ];
 
   configureFlags = [
     "--enable-rfc3195"
diff --git a/pkgs/by-name/li/libvncserver/package.nix b/pkgs/by-name/li/libvncserver/package.nix
index 077efe82adaf..828e33b6b180 100644
--- a/pkgs/by-name/li/libvncserver/package.nix
+++ b/pkgs/by-name/li/libvncserver/package.nix
@@ -8,8 +8,8 @@
   openssl,
   zlib,
   libpng,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
 
   enableShared ? !stdenv.hostPlatform.isStatic,
   buildExamples ? false,
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
   ]
   ++ lib.optionals withSystemd [
-    systemd
+    systemdLibs
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/by-name/ne/netplan/package.nix b/pkgs/by-name/ne/netplan/package.nix
index a4f43bf2bb3e..3195658f0bf4 100644
--- a/pkgs/by-name/ne/netplan/package.nix
+++ b/pkgs/by-name/ne/netplan/package.nix
@@ -4,7 +4,7 @@
   pkg-config,
   glib,
   pandoc,
-  systemd,
+  systemdLibs,
   libyaml,
   python3,
   libuuid,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     pythonenv
-    systemd
+    systemdLibs
     glib
     libyaml
     libuuid
diff --git a/pkgs/by-name/od/oddjob/package.nix b/pkgs/by-name/od/oddjob/package.nix
index d67dd7758832..ba7b78d01a99 100644
--- a/pkgs/by-name/od/oddjob/package.nix
+++ b/pkgs/by-name/od/oddjob/package.nix
@@ -9,7 +9,7 @@
   pam,
   pkg-config,
   stdenv,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libxml2
     pam
-    systemd
+    systemdLibs
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/of/ofono/package.nix b/pkgs/by-name/of/ofono/package.nix
index 5b3506f3b470..e9d34acabcff 100644
--- a/pkgs/by-name/of/ofono/package.nix
+++ b/pkgs/by-name/of/ofono/package.nix
@@ -8,7 +8,7 @@
   glib,
   dbus,
   ell,
-  systemd,
+  systemdLibs,
   bluez,
   mobile-broadband-provider-info,
   python3,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     dbus
     ell
-    systemd
+    systemdLibs
     bluez
     mobile-broadband-provider-info
   ];
diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index e875eaa94de8..7992fd2d01f6 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -15,11 +15,11 @@
   dbus,
   libnotify,
   sqlite,
-  systemd,
+  systemdLibs,
   testers,
 
   # Boolean flags
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libnotify
     sqlite
   ]
-  ++ lib.optionals withSystemd [ systemd ];
+  ++ lib.optionals withSystemd [ systemdLibs ];
 
   configureFlags = [
     (lib.enableFeature true "notifications")
diff --git a/pkgs/by-name/pl/plocate/package.nix b/pkgs/by-name/pl/plocate/package.nix
index a3ba367ab84b..31b16e45c756 100644
--- a/pkgs/by-name/pl/plocate/package.nix
+++ b/pkgs/by-name/pl/plocate/package.nix
@@ -5,8 +5,8 @@
   pkg-config,
   meson,
   ninja,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   liburing,
   zstd,
   # Absolute path of the database that updatedb writes and plocate reads by default.
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     liburing
     zstd
   ]
-  ++ lib.optionals systemdSupport [ systemd ];
+  ++ lib.optionals systemdSupport [ systemdLibs ];
 
   mesonFlags = [
     "-Dsystemunitdir=${placeholder "out"}/etc/systemd/system"
diff --git a/pkgs/by-name/rp/rpm/package.nix b/pkgs/by-name/rp/rpm/package.nix
index 17d1250d8076..3b4de4005d24 100644
--- a/pkgs/by-name/rp/rpm/package.nix
+++ b/pkgs/by-name/rp/rpm/package.nix
@@ -23,7 +23,7 @@
   #, libselinux
   rpm-sequoia,
   gettext,
-  systemd,
+  systemdLibs,
   gnupg,
   scdoc,
 
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libcap
     audit
-    systemd
+    systemdLibs
     libcap_ng
   ];
 
diff --git a/pkgs/by-name/ru/runapp/package.nix b/pkgs/by-name/ru/runapp/package.nix
index 6e6d9b1dbc02..b5a0b046a9ce 100644
--- a/pkgs/by-name/ru/runapp/package.nix
+++ b/pkgs/by-name/ru/runapp/package.nix
@@ -4,7 +4,7 @@
   lib,
   nix-update-script,
   pkg-config,
-  systemd,
+  systemdLibs,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "runapp";
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ systemd ];
+  buildInputs = [ systemdLibs ];
 
   postPatch = ''
     substituteInPlace Makefile --replace-fail "-march=native" ""
diff --git a/pkgs/by-name/si/sideswap/libsideswap-client.nix b/pkgs/by-name/si/sideswap/libsideswap-client.nix
index de4628f483fb..df6b2834e1e1 100644
--- a/pkgs/by-name/si/sideswap/libsideswap-client.nix
+++ b/pkgs/by-name/si/sideswap/libsideswap-client.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  systemd,
+  systemdLibs,
   protobuf,
 }:
 
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     protobuf
   ];
-  buildInputs = [ systemd ];
+  buildInputs = [ systemdLibs ];
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
index 56a2b5e55e57..6feb650b5e83 100644
--- a/pkgs/by-name/ta/tana/package.nix
+++ b/pkgs/by-name/ta/tana/package.nix
@@ -24,7 +24,7 @@
   nspr,
   nss,
   pango,
-  systemd,
+  systemdLibs,
   fetchurl,
   autoPatchelfHook,
   dpkg,
@@ -84,7 +84,7 @@ stdenv.mkDerivation {
 
   # Needed for Zygote
   runtimeDependencies = [
-    systemd
+    systemdLibs
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
index 227c72f898e9..c8ae257c4c01 100644
--- a/pkgs/by-name/we/wemeet/package.nix
+++ b/pkgs/by-name/we/wemeet/package.nix
@@ -17,7 +17,7 @@
   libpulseaudio,
   libgcrypt,
   dbus,
-  systemd,
+  systemdLibs,
   udev,
   libGL,
   libglvnd,
@@ -248,7 +248,7 @@ stdenv.mkDerivation {
     libpulseaudio
     libgcrypt
     dbus
-    systemd
+    systemdLibs
     udev
     libGL
     fontconfig
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
index 38affededb95..4f90db5ddb17 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
@@ -9,7 +9,7 @@
   wayland,
   wayland-protocols,
   sdbus-cpp_2,
-  systemd,
+  systemdLibs,
   pipewire,
   libdrm,
   libgbm,
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
     wayland
     wayland-protocols
     sdbus-cpp_2
-    systemd
+    systemdLibs
     pipewire
     libdrm
     libgbm
diff --git a/pkgs/by-name/xr/xrdp/package.nix b/pkgs/by-name/xr/xrdp/package.nix
index 52a826b1dd8e..f07677b4f0f5 100644
--- a/pkgs/by-name/xr/xrdp/package.nix
+++ b/pkgs/by-name/xr/xrdp/package.nix
@@ -10,7 +10,7 @@
   automake,
   libtool,
   openssl,
-  systemd,
+  systemdLibs,
   pam,
   fuse3,
   libdrm,
@@ -112,7 +112,7 @@ let
       openssl
       pam
       pixman
-      systemd
+      systemdLibs
       libx11
       libxfixes
       libxrandr
diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
index 359dcfaea817..5d8322e3c90b 100644
--- a/pkgs/by-name/xr/xrootd/package.nix
+++ b/pkgs/by-name/xr/xrootd/package.nix
@@ -17,7 +17,7 @@
   openssl,
   readline,
   scitokens-cpp,
-  systemd,
+  systemdLibs,
   voms,
   zlib,
   # If not null, move the default configuration files to "$etc/etc" and look for the configuration
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
     isa-l # not available on Apple silicon
-    systemd # only available on specific non-static Linux platforms
+    systemdLibs # only available on specific non-static Linux platforms
     voms # only available on Linux due to gsoap failing to build on Darwin
   ];
 
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 567e5e838eee..95edacbd9618 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -46,7 +46,7 @@
   openjpeg,
   openssl,
   poppler,
-  systemd,
+  systemdLibs,
   udev,
   util-linux,
   wayland,
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
     mesa-gl-headers
     openssl
-    systemd
+    systemdLibs
     udev
     wayland-protocols
     libx11
