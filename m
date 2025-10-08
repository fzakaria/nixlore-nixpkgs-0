From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] treewide: Comment out `webkitgtk_4_0`
Date: Wed, 08 Oct 2025 20:46:24 +0000
Message-ID: <450065.patch.899fd8a26cb3@nixpkgs.nixlore.dev>
In-Reply-To: <450065@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065/commits/899fd8a26cb3974bdd63caed554e47c8858e20f7
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`webkitgtk_4_0` was already transitively insecure because of `libsoup_2_4` and it will be removed soon.

Ideally, we would just replace it with `libsoup_3`-based `webkitgtk_4_1`
but it is unclear if they would work with the 4.1 ABI. At best, the programs
would only be looking for 4.0, failing to build or start, at worst there
might be conflicts with libsoup 2 symbols if that is pulled in by anything
or crashes that will only happen after certain action.

Let’s mark the packages as broken to ensure human intervention.
---
 .../networking/remote/citrix-workspace/generic.nix     |  6 ++++--
 pkgs/by-name/al/alexandria/package.nix                 |  6 ++++--
 pkgs/by-name/am/am2rlauncher/package.nix               |  6 ++++--
 pkgs/by-name/ba/balsa/package.nix                      |  6 ++++--
 pkgs/by-name/bi/bitcomet/package.nix                   |  6 ++++--
 pkgs/by-name/bo/bookworm/package.nix                   |  6 ++++--
 pkgs/by-name/de/desktop-postflop/package.nix           |  5 +++--
 pkgs/by-name/en/en-croissant/package.nix               |  6 ++++--
 pkgs/by-name/ga/gamehub/package.nix                    |  6 ++++--
 pkgs/by-name/gn/gnome-inform7/package.nix              |  6 ++++--
 pkgs/by-name/ho/holochain-launcher/package.nix         |  6 ++++--
 pkgs/by-name/in/insulator2/package.nix                 |  5 +++--
 pkgs/by-name/ko/komorebi/package.nix                   |  6 ++++--
 pkgs/by-name/mo/mouse-actions-gui/package.nix          |  5 +++--
 pkgs/by-name/ry/rymcast/package.nix                    |  6 ++++--
 pkgs/by-name/sn/snippetexpandergui/package.nix         |  6 ++++--
 pkgs/by-name/so/sonobus/package.nix                    |  6 +++---
 pkgs/by-name/sq/squirreldisk/package.nix               |  5 +++--
 pkgs/by-name/su/surf/package.nix                       | 10 +++++++---
 pkgs/by-name/to/tonelib-zoom/package.nix               |  5 +++--
 pkgs/by-name/xp/xplorer/package.nix                    |  5 +++--
 pkgs/development/compilers/chicken/5/overrides.nix     |  3 ++-
 22 files changed, 82 insertions(+), 45 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 46ed77495f2e..5240664a0f1a 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -54,7 +54,7 @@
   symlinkJoin,
   systemd,
   tzdata,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   which,
   xorg,
   zlib,
@@ -173,7 +173,7 @@ stdenv.mkDerivation rec {
     speex
     stdenv.cc.cc
     (lib.getLib systemd)
-    webkitgtk_4_0
+    # webkitgtk_4_0
     xorg.libXScrnSaver
     xorg.libXaw
     xorg.libXmu
@@ -313,6 +313,8 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     license = licenses.unfree;
     description = "Citrix Workspace";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/al/alexandria/package.nix b/pkgs/by-name/al/alexandria/package.nix
index aadbb7714255..7ada5f42977e 100644
--- a/pkgs/by-name/al/alexandria/package.nix
+++ b/pkgs/by-name/al/alexandria/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   pkg-config,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   openssl,
   nodejs,
   npmHooks,
@@ -52,13 +52,15 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     openssl
-    webkitgtk_4_0
+    # webkitgtk_4_0
     gtk3
     librsvg
     libappindicator-gtk3
   ];
 
   meta = {
+    # webkitgtk_4_0 was removed
+    broken = true;
     homepage = "https://github.com/btpf/Alexandria";
     changelog = "https://github.com/btpf/Alexandria/releases/tag/v${version}";
     description = "Minimalistic cross-platform eBook reader";
diff --git a/pkgs/by-name/am/am2rlauncher/package.nix b/pkgs/by-name/am/am2rlauncher/package.nix
index 5e3b02984760..40a7e4d860a5 100644
--- a/pkgs/by-name/am/am2rlauncher/package.nix
+++ b/pkgs/by-name/am/am2rlauncher/package.nix
@@ -5,7 +5,7 @@
   glibc,
   gtk3,
   libappindicator,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   e2fsprogs,
   libnotify,
   libgit2,
@@ -67,7 +67,7 @@ buildDotnetModule {
     glibc
     gtk3
     libappindicator
-    webkitgtk_4_0
+    # webkitgtk_4_0
     e2fsprogs
     libnotify
     libgit2
@@ -116,6 +116,8 @@ buildDotnetModule {
   '';
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     homepage = "https://github.com/AM2R-Community-Developers/AM2RLauncher";
     description = "Front-end for dealing with AM2R updates and mods";
     longDescription = ''
diff --git a/pkgs/by-name/ba/balsa/package.nix b/pkgs/by-name/ba/balsa/package.nix
index b1fbefb4e7cf..5a3201507f1e 100644
--- a/pkgs/by-name/ba/balsa/package.nix
+++ b/pkgs/by-name/ba/balsa/package.nix
@@ -19,7 +19,7 @@
   ninja,
   pkg-config,
   sqlite,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   wrapGAppsHook3,
 }:
 
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     openssl
     sqlite
-    webkitgtk_4_0
+    # webkitgtk_4_0
   ];
 
   mesonFlags = [
@@ -78,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "E-mail client for GNOME";
     homepage = "https://gitlab.gnome.org/GNOME/balsa";
     changelog = "https://gitlab.gnome.org/GNOME/balsa/-/blob/master/ChangeLog";
diff --git a/pkgs/by-name/bi/bitcomet/package.nix b/pkgs/by-name/bi/bitcomet/package.nix
index 40395e291687..0ad83f9207b6 100644
--- a/pkgs/by-name/bi/bitcomet/package.nix
+++ b/pkgs/by-name/bi/bitcomet/package.nix
@@ -6,7 +6,7 @@
   fetchurl,
   desktop-file-utils,
   dpkg,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   runScript ? "BitComet",
 }:
 
@@ -15,6 +15,8 @@ let
   version = "2.15.0";
 
   meta = {
+    # webkitgtk_4_0 was removed
+    broken = true;
     homepage = "https://www.bitcomet.com";
     description = "BitTorrent download client";
     mainProgram = "BitComet";
@@ -82,7 +84,7 @@ buildFHSEnv {
     pkgs:
     [
       bitcomet
-      webkitgtk_4_0
+      # webkitgtk_4_0
     ]
     ++ appimageTools.defaultFhsEnvArgs.targetPkgs pkgs;
 
diff --git a/pkgs/by-name/bo/bookworm/package.nix b/pkgs/by-name/bo/bookworm/package.nix
index 1195f4b90ae9..d68f8da9219f 100644
--- a/pkgs/by-name/bo/bookworm/package.nix
+++ b/pkgs/by-name/bo/bookworm/package.nix
@@ -24,7 +24,7 @@
   unar,
   unzip,
   vala,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   wrapGAppsHook3,
 }:
 
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
     poppler
     python3
     sqlite
-    webkitgtk_4_0
+    # webkitgtk_4_0
   ];
 
   postPatch = ''
@@ -92,6 +92,8 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "Simple, focused eBook reader";
     mainProgram = "com.github.babluboy.bookworm";
     longDescription = ''
diff --git a/pkgs/by-name/de/desktop-postflop/package.nix b/pkgs/by-name/de/desktop-postflop/package.nix
index 4e400c9a3e1e..a3eec5bbb07d 100644
--- a/pkgs/by-name/de/desktop-postflop/package.nix
+++ b/pkgs/by-name/de/desktop-postflop/package.nix
@@ -8,7 +8,6 @@
   pkg-config,
   gtk3,
   libsoup_2_4,
-  webkitgtk_4_0,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -54,7 +53,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     gtk3
     libsoup_2_4
-    webkitgtk_4_0
+    # webkitgtk_4_0
   ];
 
   postInstall = ''
@@ -74,6 +73,8 @@ rustPlatform.buildRustPackage rec {
   ];
 
   meta = {
+    # webkitgtk_4_0 was removed
+    broken = true;
     changelog = "https://github.com/b-inary/desktop-postflop/releases/tag/${src.rev}";
     description = "Free, open-source GTO solver for Texas hold'em poker";
     homepage = "https://github.com/b-inary/desktop-postflop";
diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
index 543c56115ac3..86772e48dd58 100644
--- a/pkgs/by-name/en/en-croissant/package.nix
+++ b/pkgs/by-name/en/en-croissant/package.nix
@@ -13,7 +13,7 @@
 
   openssl,
   libsoup_2_4,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   gst_all_1,
 }:
 
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     openssl
     libsoup_2_4
-    webkitgtk_4_0
+    # webkitgtk_4_0
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-bad
@@ -66,6 +66,8 @@ rustPlatform.buildRustPackage rec {
   '';
 
   meta = {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "Ultimate Chess Toolkit";
     homepage = "https://github.com/franciscoBSalgueiro/en-croissant/";
     license = lib.licenses.gpl3Only;
diff --git a/pkgs/by-name/ga/gamehub/package.nix b/pkgs/by-name/ga/gamehub/package.nix
index cb2ab9bdfcfa..af8f214cbc0c 100644
--- a/pkgs/by-name/ga/gamehub/package.nix
+++ b/pkgs/by-name/ga/gamehub/package.nix
@@ -14,7 +14,7 @@
   libsoup_2_4,
   json-glib,
   sqlite,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   libmanette,
   libXtst,
   wrapGAppsHook3,
@@ -50,10 +50,12 @@ stdenv.mkDerivation rec {
     libsoup_2_4
     libXtst
     sqlite
-    webkitgtk_4_0
+    # webkitgtk_4_0
   ];
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     homepage = "https://tkashkin.github.io/projects/gamehub";
     description = "Unified library for all your games";
     longDescription = ''
diff --git a/pkgs/by-name/gn/gnome-inform7/package.nix b/pkgs/by-name/gn/gnome-inform7/package.nix
index 0c2aacc1a5bb..5346e9443f71 100644
--- a/pkgs/by-name/gn/gnome-inform7/package.nix
+++ b/pkgs/by-name/gn/gnome-inform7/package.nix
@@ -20,7 +20,7 @@
   gobject-introspection,
   vala,
   gtk-doc,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   gtksourceview3,
   gspell,
   libxml2,
@@ -124,7 +124,7 @@ stdenv.mkDerivation {
     gtk3
     gtksourceview3
     gspell
-    webkitgtk_4_0
+    # webkitgtk_4_0
     libxml2
     goocanvas2
     libplist
@@ -137,6 +137,8 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "Inform 7 for the Gnome platform";
     longDescription = ''
       This version of Inform 7 for the Gnome platform was created by Philip Chimento, based on a design by Graham Nelson and Andrew Hunter.
diff --git a/pkgs/by-name/ho/holochain-launcher/package.nix b/pkgs/by-name/ho/holochain-launcher/package.nix
index 8e3b718f0692..a4c713a278f8 100644
--- a/pkgs/by-name/ho/holochain-launcher/package.nix
+++ b/pkgs/by-name/ho/holochain-launcher/package.nix
@@ -5,7 +5,7 @@
   autoPatchelfHook,
   dpkg,
   openssl,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   libappindicator,
   wrapGAppsHook3,
   shared-mime-info,
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     openssl
-    webkitgtk_4_0
+    # webkitgtk_4_0
     libappindicator
 
     glib-networking
@@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "Cross-platform executable that launches a local Holochain conductor, and installs and opens apps";
     homepage = "https://github.com/holochain/launcher";
     maintainers = [ maintainers.steveej ];
diff --git a/pkgs/by-name/in/insulator2/package.nix b/pkgs/by-name/in/insulator2/package.nix
index b74147d0e620..99b218789fad 100644
--- a/pkgs/by-name/in/insulator2/package.nix
+++ b/pkgs/by-name/in/insulator2/package.nix
@@ -20,7 +20,6 @@
   freetype,
   libsoup_2_4,
   openssl,
-  webkitgtk_4_0,
 }:
 
 stdenv.mkDerivation rec {
@@ -82,12 +81,14 @@ stdenv.mkDerivation rec {
     freetype
     libsoup_2_4
     openssl
-    webkitgtk_4_0
+    # webkitgtk_4_0
   ];
 
   env.OPENSSL_NO_VENDOR = 1;
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "Client UI to inspect Kafka topics, consume, produce and much more";
     homepage = "https://github.com/andrewinci/insulator2";
     license = licenses.gpl3Only;
diff --git a/pkgs/by-name/ko/komorebi/package.nix b/pkgs/by-name/ko/komorebi/package.nix
index 8500661395e1..5983473634c7 100644
--- a/pkgs/by-name/ko/komorebi/package.nix
+++ b/pkgs/by-name/ko/komorebi/package.nix
@@ -8,7 +8,7 @@
   glib,
   gtk3,
   libgee,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   clutter-gtk,
   clutter-gst,
   ninja,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     libgee
-    webkitgtk_4_0
+    # webkitgtk_4_0
     clutter-gtk
     clutter-gst
   ];
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "Beautiful and customizable wallpaper manager for Linux";
     homepage = "https://github.com/Komorebi-Fork/komorebi";
     license = licenses.gpl3Only;
diff --git a/pkgs/by-name/mo/mouse-actions-gui/package.nix b/pkgs/by-name/mo/mouse-actions-gui/package.nix
index 485b4faecafa..ed2e60f79afb 100644
--- a/pkgs/by-name/mo/mouse-actions-gui/package.nix
+++ b/pkgs/by-name/mo/mouse-actions-gui/package.nix
@@ -16,7 +16,6 @@
   udevCheckHook,
   gtk3,
   libsoup_2_4,
-  webkitgtk_4_0,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -49,7 +48,7 @@ rustPlatform.buildRustPackage rec {
     # Tauri deps
     gtk3
     libsoup_2_4
-    webkitgtk_4_0
+    # webkitgtk_4_0
   ];
 
   npmDeps = fetchNpmDeps {
@@ -69,6 +68,8 @@ rustPlatform.buildRustPackage rec {
   '';
 
   meta = {
+    # webkitgtk_4_0 was removed
+    broken = true;
     changelog = "https://github.com/jersou/mouse-actions/blob/${src.rev}/CHANGELOG.md";
     description = "Mouse event based command executor, a mix between Easystroke and Comiz edge commands";
     homepage = "https://github.com/jersou/mouse-actions";
diff --git a/pkgs/by-name/ry/rymcast/package.nix b/pkgs/by-name/ry/rymcast/package.nix
index 26d8d851fd24..8ba351fafe1a 100644
--- a/pkgs/by-name/ry/rymcast/package.nix
+++ b/pkgs/by-name/ry/rymcast/package.nix
@@ -7,7 +7,7 @@
   alsa-lib,
   curl,
   gtk3,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   zenity,
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     curl
     gtk3
     (lib.getLib stdenv.cc.cc)
-    webkitgtk_4_0
+    # webkitgtk_4_0
     zenity
   ];
 
@@ -43,6 +43,8 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "Player for Mega Drive/Genesis VGM files";
     homepage = "https://www.inphonik.com/products/rymcast-genesis-vgm-player/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/sn/snippetexpandergui/package.nix b/pkgs/by-name/sn/snippetexpandergui/package.nix
index 4f968e5a98ec..6a1f172e7617 100644
--- a/pkgs/by-name/sn/snippetexpandergui/package.nix
+++ b/pkgs/by-name/sn/snippetexpandergui/package.nix
@@ -7,7 +7,7 @@
   installShellFiles,
   xorg,
   gtk3,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
   snippetexpanderd,
   snippetexpanderx,
 }:
@@ -33,7 +33,7 @@ buildGoModule rec {
   buildInputs = [
     xorg.libX11
     gtk3
-    webkitgtk_4_0
+    # webkitgtk_4_0
     snippetexpanderd
     snippetexpanderx
   ];
@@ -68,6 +68,8 @@ buildGoModule rec {
   '';
 
   meta = {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "Your little expandable text snippet helper GUI";
     homepage = "https://snippetexpander.org";
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/by-name/so/sonobus/package.nix b/pkgs/by-name/so/sonobus/package.nix
index bdcc44d62730..c3de44a3f59f 100644
--- a/pkgs/by-name/so/sonobus/package.nix
+++ b/pkgs/by-name/so/sonobus/package.nix
@@ -17,7 +17,6 @@
   libopus,
   curl,
   gtk3,
-  webkitgtk_4_0,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libopus
     curl
     gtk3
-    webkitgtk_4_0
+    # webkitgtk_4_0
   ];
 
   runtimeDependencies = [
@@ -76,12 +75,13 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "High-quality network audio streaming";
     homepage = "https://sonobus.net/";
     license = with licenses; [ gpl3Plus ];
     maintainers = with maintainers; [ PowerUser64 ];
     platforms = platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "sonobus";
   };
 })
diff --git a/pkgs/by-name/sq/squirreldisk/package.nix b/pkgs/by-name/sq/squirreldisk/package.nix
index bcc10d9b8dee..3624e7e84cb1 100644
--- a/pkgs/by-name/sq/squirreldisk/package.nix
+++ b/pkgs/by-name/sq/squirreldisk/package.nix
@@ -19,7 +19,6 @@
   libsoup_2_4,
   openssl,
   parallel-disk-usage,
-  webkitgtk_4_0,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -82,7 +81,7 @@ rustPlatform.buildRustPackage rec {
     gtk3
     libsoup_2_4
     openssl
-    webkitgtk_4_0
+    # webkitgtk_4_0
   ];
 
   # Disable checkPhase, since the project doesn't contain tests
@@ -102,6 +101,8 @@ rustPlatform.buildRustPackage rec {
     '';
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "Cross-platform disk usage analysis tool";
     homepage = "https://www.squirreldisk.com/";
     license = licenses.agpl3Only;
diff --git a/pkgs/by-name/su/surf/package.nix b/pkgs/by-name/su/surf/package.nix
index 1e902f4ad50f..fe1c29899ae5 100644
--- a/pkgs/by-name/su/surf/package.nix
+++ b/pkgs/by-name/su/surf/package.nix
@@ -10,7 +10,8 @@
   gsettings-desktop-schemas,
   gtk2,
   libsoup_2_4,
-  webkitgtk_4_0,
+  # webkitgtk_4_0,
+  webkitgtk_4_1,
   xorg,
   dmenu,
   findutils,
@@ -42,7 +43,7 @@ stdenv.mkDerivation rec {
     gsettings-desktop-schemas
     gtk2
     libsoup_2_4
-    webkitgtk_4_0
+    # webkitgtk_4_0
   ]
   ++ (with gst_all_1; [
     # Audio & video support for webkitgtk WebView
@@ -75,6 +76,9 @@ stdenv.mkDerivation rec {
     '';
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed. master is supposed to support 4.1
+    # but it crashes with BadWindow X Error
+    broken = true;
     description = "Simple web browser based on WebKitGTK";
     mainProgram = "surf";
     longDescription = ''
@@ -85,7 +89,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://surf.suckless.org";
     license = licenses.mit;
-    platforms = webkitgtk_4_0.meta.platforms;
+    platforms = webkitgtk_4_1.meta.platforms;
     maintainers = with maintainers; [ joachifm ];
   };
 }
diff --git a/pkgs/by-name/to/tonelib-zoom/package.nix b/pkgs/by-name/to/tonelib-zoom/package.nix
index 32ba6b2bb39e..2d2e9d62fcf8 100644
--- a/pkgs/by-name/to/tonelib-zoom/package.nix
+++ b/pkgs/by-name/to/tonelib-zoom/package.nix
@@ -13,7 +13,6 @@
   libXrandr,
   libXrender,
   libjack2,
-  webkitgtk_4_0,
 }:
 
 stdenv.mkDerivation rec {
@@ -35,7 +34,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     freetype
     libglvnd
-    webkitgtk_4_0
+    # webkitgtk_4_0
   ]
   ++ runtimeDependencies;
 
@@ -56,6 +55,8 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "ToneLib Zoom – change and save all the settings in your Zoom(r) guitar pedal";
     homepage = "https://tonelib.net/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/xp/xplorer/package.nix b/pkgs/by-name/xp/xplorer/package.nix
index 33bc53e5ecae..1b88e9e984d7 100644
--- a/pkgs/by-name/xp/xplorer/package.nix
+++ b/pkgs/by-name/xp/xplorer/package.nix
@@ -14,7 +14,6 @@
   openssl,
   pkg-config,
   rustPlatform,
-  webkitgtk_4_0,
 }:
 
 let
@@ -75,7 +74,7 @@ rustPlatform.buildRustPackage {
     freetype
     libsoup_2_4
     gtk3
-    webkitgtk_4_0
+    # webkitgtk_4_0
   ];
 
   checkFlags = [
@@ -88,6 +87,8 @@ rustPlatform.buildRustPackage {
   '';
 
   meta = with lib; {
+    # webkitgtk_4_0 was removed
+    broken = true;
     description = "Customizable, modern file manager";
     homepage = "https://xplorer.space";
     license = licenses.asl20;
diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index d4d2bc26d076..861c47348091 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -193,7 +193,6 @@ in
       addToNativeBuildInputs pkgs.taglib_1 old
     );
   uuid-lib = addToBuildInputs pkgs.libuuid;
-  webview = addToBuildInputsWithPkgConfig pkgs.webkitgtk_4_0;
   ws-client = addToBuildInputs pkgs.zlib;
   xlib = addToPropagatedBuildInputs pkgs.xorg.libX11;
   yaml = addToBuildInputs pkgs.libyaml;
@@ -302,6 +301,8 @@ in
   sundials = broken;
   svn-client = broken;
   tokyocabinet = broken;
+  # webkitgtk_4_0 was removed
+  webview = broken;
 
   # mark broken darwin
 
