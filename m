From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pangomm: rename to pangomm_1_4
Date: Sat, 05 Sep 2026 07:14:14 +0000
Message-ID: <560130.patch.d3c747a9ba3b@nixpkgs.nixlore.dev>
In-Reply-To: <560130@nixpkgs.nixlore.dev>
References: <560130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560130/commits/d3c747a9ba3b1773824b052ed1701f316d8c8052
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the older ABI version as the default seems odd and the different
pangomm packages appear to be fundamentally incompatible, so drop the
unsuffixed version similar to webkitgtk and as discussed in [1].

[1] https://github.com/NixOS/nixpkgs/pull/543345#issuecomment-5199018730
---
 pkgs/by-name/ar/ardour/package.nix             | 4 ++--
 pkgs/by-name/ar/ardour_8/package.nix           | 4 ++--
 pkgs/by-name/dc/dcpomatic/package.nix          | 4 ++--
 pkgs/by-name/gt/gtkmm3/package.nix             | 4 ++--
 pkgs/by-name/so/solvespace/package.nix         | 4 ++--
 pkgs/by-name/tr/trillian-im/package.nix        | 4 ++--
 pkgs/by-name/wo/workrave/package.nix           | 4 ++--
 pkgs/development/libraries/pangomm/default.nix | 1 +
 pkgs/top-level/aliases.nix                     | 1 +
 pkgs/top-level/all-packages.nix                | 3 +--
 10 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
index 727bbfb74f85..0f033bf26113 100644
--- a/pkgs/by-name/ar/ardour/package.nix
+++ b/pkgs/by-name/ar/ardour/package.nix
@@ -49,7 +49,7 @@
   lv2,
   makeWrapper,
   pango,
-  pangomm,
+  pangomm_1_4,
   perl,
   pkg-config,
   python3,
@@ -165,7 +165,7 @@ let
       lrdf
       lv2
       pango
-      pangomm
+      pangomm_1_4
       perl
       python3
       qm-dsp
diff --git a/pkgs/by-name/ar/ardour_8/package.nix b/pkgs/by-name/ar/ardour_8/package.nix
index c2d57cfcdd91..766c6ebc7891 100644
--- a/pkgs/by-name/ar/ardour_8/package.nix
+++ b/pkgs/by-name/ar/ardour_8/package.nix
@@ -43,7 +43,7 @@
   lv2,
   makeWrapper,
   pango,
-  pangomm,
+  pangomm_1_4,
   perl,
   pkg-config,
   python3,
@@ -152,7 +152,7 @@ stdenv.mkDerivation (
       lrdf
       lv2
       pango
-      pangomm
+      pangomm_1_4
       perl
       python3
       qm-dsp
diff --git a/pkgs/by-name/dc/dcpomatic/package.nix b/pkgs/by-name/dc/dcpomatic/package.nix
index 54c14a28031f..a9815ee449c1 100644
--- a/pkgs/by-name/dc/dcpomatic/package.nix
+++ b/pkgs/by-name/dc/dcpomatic/package.nix
@@ -17,7 +17,7 @@
   libzip,
   bzip2,
   fontconfig,
-  pangomm,
+  pangomm_1_4,
   libxmlxx,
   libssh,
   xmlsec,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     libzip
     bzip2
-    pangomm
+    pangomm_1_4
     leqm-nrt
     libttf
     libcxml
diff --git a/pkgs/by-name/gt/gtkmm3/package.nix b/pkgs/by-name/gt/gtkmm3/package.nix
index e753218ed3a3..c1cf3a8489aa 100644
--- a/pkgs/by-name/gt/gtkmm3/package.nix
+++ b/pkgs/by-name/gt/gtkmm3/package.nix
@@ -9,7 +9,7 @@
   gtk3,
   glibmm,
   cairomm_1_0,
-  pangomm,
+  pangomm_1_4,
   atkmm,
   libepoxy,
   gnome,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     atkmm
     cairomm_1_0
-    pangomm
+    pangomm_1_4
   ];
 
   # https://bugzilla.gnome.org/show_bug.cgi?id=764521
diff --git a/pkgs/by-name/so/solvespace/package.nix b/pkgs/by-name/so/solvespace/package.nix
index 6c777902041b..beb298c35957 100644
--- a/pkgs/by-name/so/solvespace/package.nix
+++ b/pkgs/by-name/so/solvespace/package.nix
@@ -23,7 +23,7 @@
   libspnav,
   libthai,
   libxkbcommon,
-  pangomm,
+  pangomm_1_4,
   pcre2,
   util-linuxMinimal, # provides libmount
   libxtst,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     libspnav
     libthai
     libxkbcommon
-    pangomm
+    pangomm_1_4
     pcre2
     util-linuxMinimal
     libpthread-stubs
diff --git a/pkgs/by-name/tr/trillian-im/package.nix b/pkgs/by-name/tr/trillian-im/package.nix
index e8ed48d57429..c2fdf9dc319d 100644
--- a/pkgs/by-name/tr/trillian-im/package.nix
+++ b/pkgs/by-name/tr/trillian-im/package.nix
@@ -11,7 +11,7 @@
   gtkmm3,
   libnotify,
   libsecret,
-  pangomm,
+  pangomm_1_4,
   libxscrnsaver,
   libpulseaudio,
   librsvg,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     gtkmm3
     libnotify
     libsecret
-    pangomm
+    pangomm_1_4
     libxscrnsaver
     libpulseaudio
     librsvg
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index 3d805a12a088..9a679a3636ca 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -20,7 +20,7 @@
   gtkmm3,
   atk,
   pango,
-  pangomm,
+  pangomm_1_4,
   cairo,
   cairomm_1_0,
   dbus,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtkmm3
     atk
     pango
-    pangomm
+    pangomm_1_4
     cairo
     cairomm_1_0
     dbus
diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
index 8224b3a05f0f..f55035b0310c 100644
--- a/pkgs/development/libraries/pangomm/default.nix
+++ b/pkgs/development/libraries/pangomm/default.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "pangomm";
+      attrPath = "pangomm_1_4";
       versionPolicy = "odd-unstable";
       freeze = true;
     };
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d419cc1c18d5..db2bcde76982 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1953,6 +1953,7 @@ mapAliases {
   pal = throw "pal has been removed, as it was broken"; # Added 2025-08-25
   pam_pgsql = pam-pgsql; # Added 2025-12-16
   pangolin = throw "pangolin has been removed due to lack of maintenance"; # Added 2025-11-17
+  pangomm = throw "'pangomm' attribute has been removed from nixpkgs. Use a 'pangomm_*' attribute with an explicit ABI version instead."; # Added 2026-09-05
   pangomm_2_42 = throw "'pangomm_2_42' has been removed as this version of pangomm was unused in nixpkgs and unmaintained upstream"; # Added 2026-09-05
   paper-gtk-theme = throw "'paper-gtk-theme' has been removed because its source is no longer available"; # Added 2026-07-30
   paper-plane = throw "'paper-plane' has been removed as it is unmaintained upstream and depends on vulnerable tdlib version."; # Added 2026-02-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5557ebcf583..8a4e6d60a009 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5764,8 +5764,7 @@ with pkgs;
   # Not moved to aliases while we decide if we should split the package again.
   atk = at-spi2-core;
 
-  pangomm = callPackage ../development/libraries/pangomm { };
-
+  pangomm_1_4 = callPackage ../development/libraries/pangomm { };
   pangomm_2_48 = callPackage ../development/libraries/pangomm/2.48.nix { };
 
   gtk2-x11 = gtk2.override {
