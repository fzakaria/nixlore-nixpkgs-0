From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] libappindicator-gtk2: drop
Date: Mon, 10 Aug 2026 20:34:30 +0000
Message-ID: <551259.patch.f112b0f31233@nixpkgs.nixlore.dev>
In-Reply-To: <551259@nixpkgs.nixlore.dev>
References: <551259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551259/commits/f112b0f31233ecce4a41925789a12774f5fbd90e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libappindicator-gtk2 provides compatibility for GTK 2 applications, and
is mostly unused in Nixpkgs. since GTK 2 is long deprecated and being
removed from Nixpkgs, we remove this as well.

libappindicator and libappindicator-gtk3 continue to be fully identical,
and it may be worth a cleanup later to fully unify them and make one an
alias proper.
---
 pkgs/by-name/li/libappindicator/package.nix   | 49 ++++---------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  3 +-
 .../top-level/pkg-config/pkg-config-data.json |  5 --
 4 files changed, 12 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/li/libappindicator/package.nix b/pkgs/by-name/li/libappindicator/package.nix
index e820f7321089..aee6340705ac 100644
--- a/pkgs/by-name/li/libappindicator/package.nix
+++ b/pkgs/by-name/li/libappindicator/package.nix
@@ -6,10 +6,6 @@
   autoreconfHook,
   glib,
   dbus-glib,
-  gtkVersion ? "3",
-  gtk2,
-  libindicator-gtk2,
-  libdbusmenu-gtk2,
   gtk3,
   libindicator-gtk3,
   libdbusmenu-gtk3,
@@ -18,19 +14,14 @@
   gobject-introspection,
   monoSupport ? false,
   mono,
-  gtk-sharp-2_0,
   gtk-sharp-3_0,
   testers,
 }:
 
-let
-  throwBadGtkVersion = throw "unknown GTK version ${gtkVersion}";
-in
-
 stdenv.mkDerivation (finalAttrs: {
   pname =
     let
-      postfix = if monoSupport then "sharp" else "gtk${gtkVersion}";
+      postfix = if monoSupport then "sharp" else "gtk3";
     in
     "libappindicator-${postfix}";
   version = "12.10.1+20.10.20200706.1";
@@ -54,35 +45,19 @@ stdenv.mkDerivation (finalAttrs: {
     gtk-doc
   ];
 
-  propagatedBuildInputs =
-    {
-      "2" = [
-        gtk2
-        libdbusmenu-gtk2
-      ];
-      "3" = [
-        gtk3
-        libdbusmenu-gtk3
-      ];
-    }
-    .${gtkVersion} or throwBadGtkVersion;
+  propagatedBuildInputs = [
+    gtk3
+    libdbusmenu-gtk3
+  ];
 
   buildInputs = [
     glib
     dbus-glib
-    {
-      "2" = libindicator-gtk2;
-      "3" = libindicator-gtk3;
-    }
-    .${gtkVersion} or throwBadGtkVersion
+    libindicator-gtk3
   ]
   ++ lib.optionals monoSupport [
     mono
-    {
-      "2" = gtk-sharp-2_0;
-      "3" = gtk-sharp-3_0;
-    }
-    .${gtkVersion} or throwBadGtkVersion
+    gtk-sharp-3_0
   ];
 
   preAutoreconf = ''
@@ -93,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     "CFLAGS=-Wno-error"
     "--sysconfdir=/etc"
     "--localstatedir=/var"
-    "--with-gtk=${gtkVersion}"
+    "--with-gtk=3"
   ];
 
   doCheck = false; # generates shebangs in check phase, too lazy to fix
@@ -112,12 +87,8 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21
       lgpl3
     ];
-    pkgConfigModules =
-      {
-        "2" = [ "appindicator-0.1" ];
-        "3" = [ "appindicator3-0.1" ];
-      }
-      .${gtkVersion} or throwBadGtkVersion;
+    pkgConfigModules = [ "appindicator3-0.1" ];
+
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.msteen ];
     # TODO: Resolve the issues with the Mono bindings.
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2d22cd05348d..71fb82c6bb8a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1256,6 +1256,7 @@ mapAliases {
   lexical = throw "'lexical' has been removed because it was deprecated and archived upstream. Consider using 'beamPackages.expert' instead"; # Added 2026-02-24
   lfe = warnAlias "'lfe' is deprecated in favor of using the beamPackages sets. Use 'beam27Packages.lfe' instead." beam27Packages.lfe; # added 2026-06-15
   lfs = throw "'lfs' has been renamed to/replaced by 'dysk'"; # Converted to throw 2025-10-27
+  libappindicator-gtk2 = throw "'libappindicator-gtk2' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-10
   libAppleWM = libapplewm; # Added 2026-02-04
   libast = throw "'libast' has been removed due to lack of maintenance upstream."; # Added 2025-06-09
   libayatana-appindicator-gtk3 = throw "'libayatana-appindicator-gtk3' has been renamed to/replaced by 'libayatana-appindicator'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3219c004343c..96e4e714e205 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5924,8 +5924,7 @@ with pkgs;
 
   lcms = lcms2;
 
-  libappindicator-gtk2 = libappindicator.override { gtkVersion = "2"; };
-  libappindicator-gtk3 = libappindicator.override { gtkVersion = "3"; };
+  libappindicator-gtk3 = libappindicator;
 
   libbass = (callPackage ../development/libraries/audio/libbass { }).bass;
   libbass_fx = (callPackage ../development/libraries/audio/libbass { }).bass_fx;
diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index fd362323c12b..6f2dd02437bc 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -131,11 +131,6 @@
         "alsa-lib"
       ]
     },
-    "appindicator-0.1": {
-      "attrPath": [
-        "libappindicator-gtk2"
-      ]
-    },
     "appindicator3-0.1": {
       "attrPath": [
         "libappindicator-gtk3"
