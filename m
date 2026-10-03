From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for desktop service daemons
Date: Sat, 03 Oct 2026 13:44:03 +0000
Message-ID: <569817.patch.bdcaebd1b07b@nixpkgs.nixlore.dev>
In-Reply-To: <569817@nixpkgs.nixlore.dev>
References: <569817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569817/commits/bdcaebd1b07be7bfa88d9e6dc187e981dd3415b8
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/sddm/unwrapped.nix | 4 ++--
 pkgs/by-name/co/colord/package.nix                    | 6 +++---
 pkgs/by-name/du/dunst/package.nix                     | 4 ++--
 pkgs/by-name/fl/flatpak/package.nix                   | 6 +++---
 pkgs/by-name/vt/vte/package.nix                       | 6 +++---
 pkgs/by-name/xs/xscreensaver/package.nix              | 6 +++---
 6 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
index f8638fccd149..62f882735efe 100644
--- a/pkgs/applications/display-managers/sddm/unwrapped.nix
+++ b/pkgs/applications/display-managers/sddm/unwrapped.nix
@@ -12,7 +12,7 @@
   qtbase,
   qtdeclarative,
   qtquickcontrols2 ? null,
-  systemd,
+  systemdLibs,
   xkeyboard-config,
   nixosTests,
   docutils,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtdeclarative
     qtquickcontrols2
-    systemd
+    systemdLibs
   ];
 
   # We will wrap manually later
diff --git a/pkgs/by-name/co/colord/package.nix b/pkgs/by-name/co/colord/package.nix
index d7f21b18bff0..b240c457e964 100644
--- a/pkgs/by-name/co/colord/package.nix
+++ b/pkgs/by-name/co/colord/package.nix
@@ -12,8 +12,8 @@
   lcms2,
   sqlite,
   udev,
-  systemd,
-  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemdLibs,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   dbus,
   gobject-introspection,
   argyllcms,
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     udev
   ]
   ++ lib.optionals enableSystemd [
-    systemd
+    systemdLibs
   ]
   ++ lib.optionals enableDaemon [
     polkit
diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix
index b180e243947b..6bb409fbec2f 100644
--- a/pkgs/by-name/du/dunst/package.nix
+++ b/pkgs/by-name/du/dunst/package.nix
@@ -11,7 +11,7 @@
   coreutils,
   cairo,
   dbus,
-  systemd,
+  systemdLibs,
   gdk-pixbuf,
   glib,
   libx11,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     pkg-config
     which
-    systemd
+    systemdLibs
     makeWrapper
   ];
 
diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 4c91deefc4cd..1aed7d57a3aa 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -46,7 +46,7 @@
   shared-mime-info,
   socat,
   replaceVars,
-  systemd,
+  systemdLibs,
   testers,
   valgrind,
   validatePkgConfig,
@@ -75,7 +75,7 @@
   withP11Kit ? lib.meta.availableOn stdenv.hostPlatform p11-kit,
   withPolkit ? lib.meta.availableOn stdenv.hostPlatform polkit,
   withSELinuxModule ? false,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -226,7 +226,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withGlibNetworking glib-networking
   ++ lib.optional withMalcontent malcontent
   ++ lib.optional withPolkit polkit
-  ++ lib.optional withSystemd systemd;
+  ++ lib.optional withSystemd systemdLibs;
 
   # Required by flatpak.pc
   propagatedBuildInputs = [
diff --git a/pkgs/by-name/vt/vte/package.nix b/pkgs/by-name/vt/vte/package.nix
index b31a5c683e22..83d610078ce5 100644
--- a/pkgs/by-name/vt/vte/package.nix
+++ b/pkgs/by-name/vt/vte/package.nix
@@ -28,8 +28,8 @@
   lz4,
   icu,
   simdutf,
-  systemd,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemdLibs,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   fast-float,
   nixosTests,
   blackbox-terminal,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     simdutf
   ]
   ++ lib.optionals systemdSupport [
-    systemd
+    systemdLibs
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (darwinMinVersionHook "13.3")
diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
index 85d73acc5058..1a5d19899eb5 100644
--- a/pkgs/by-name/xs/xscreensaver/package.nix
+++ b/pkgs/by-name/xs/xscreensaver/package.nix
@@ -25,9 +25,9 @@
   perlPackages,
   appres,
   pkg-config,
-  systemd,
+  systemdLibs,
   forceInstallAllHacks ? true,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   nixosTests,
   replaceVars,
   wrapperPrefix ? "/run/wrappers/bin",
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     perlPackages.MozillaCA
     perlPackages.perl
   ]
-  ++ lib.optionals withSystemd [ systemd ];
+  ++ lib.optionals withSystemd [ systemdLibs ];
 
   postPatch = ''
     pushd hacks
