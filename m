From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] gnome2: drop package set
Date: Thu, 23 Jul 2026 14:52:52 +0000
Message-ID: <544888.patch.80bdbb74753e@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/80bdbb74753e8b229ea56ba88d8f70afb137510b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the gnome2 namespace nebulously refers to an gnome 2, a desktop we never
properly packaged. now it holds a bunch of gtk2 or otherwise unused
packages. its contents were handled in previous commits, and now that it
is empty except for aliases, we drop the namespace entirely. aliases
were added only for the recent additions to the list, as the ones from
before 2024 seem to have little use and are no longer kept in
aliases.nix.
---
 pkgs/desktops/gnome-2/default.nix             | 65 -------------------
 .../haskell-modules/make-package-set.nix      |  2 +-
 pkgs/development/idris-modules/default.nix    |  2 +-
 pkgs/top-level/aliases.nix                    | 10 +++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 12 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/default.nix

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
deleted file mode 100644
index ade9e733c938..000000000000
--- a/pkgs/desktops/gnome-2/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  config,
-  stdenv,
-  pkgs,
-  lib,
-}:
-
-lib.makeScope pkgs.newScope (
-  self: with self; {
-  }
-)
-// lib.optionalAttrs config.allowAliases {
-  # added 2024-12-02
-  glib = throw "gnome2.glib has been removed, please use top-level glib";
-  glibmm = throw "gnome2.glibmm has been removed, please use top-level glibmm";
-  atk = throw "gnome2.atk has been removed, please use top-level atk";
-  atkmm = throw "gnome2.atkmm has been removed, please use top-level atkmm";
-  cairo = throw "gnome2.cairo has been removed, please use top-level cairo";
-  pango = throw "gnome2.pango has been removed, please use top-level pango";
-  pangomm = throw "gnome2.pangomm has been removed, please use top-level pangomm";
-  gtkmm2 = throw "gnome2.gtkmm2 has been removed, please use top-level gtkmm2";
-  libcanberra-gtk2 = throw "gnome2.libcanberra-gtk2 has been removed, please use top-level libcanberra-gtk2";
-  libsoup = throw "gnome2.libsoup has been removed, please use top-level libsoup_2_4";
-  libwnck2 = throw "gnome2.libwnck2 has been removed, please use top-level libwnck2";
-  gtk-doc = throw "gnome2.gtk-doc has been removed, please use top-level gtk-doc";
-  gnome-doc-utils = throw "gnome2.gnome-doc-utils has been removed, please use top-level gnome-doc-utils";
-  gvfs = throw "gnome2.gvfs has been removed, please use top-level gvfs";
-  gtk = throw "gnome2.gtk has been removed, please use top-level gtk2";
-  gtkmm = throw "gnome2.gtkmm has been removed, please use top-level gtkmm2";
-  gtkdoc = throw "gnome2.gtkdoc has been removed, please use top-level gtk-doc";
-  gtkglext = throw "gnome2.gtkglext has been removed, please use top-level gtkglext";
-  startup_notification = throw "gnome2.startup_notification has been removed, please use top-level libstartup_notification";
-  startupnotification = throw "gnome2.startupnotification has been removed, please use top-level libstartup_notification";
-  gnomedocutils = throw "gnome2.gnomedocutils has been removed, please use top-level gnome-doc-utils";
-  gnome-icon-theme = throw "gnome2.gnome-icon-theme has been removed, please use top-level gnome-icon-theme";
-  gnome_icon_theme = throw "gnome2.gnome_icon_theme has been removed, please use top-level gnome-icon-theme";
-  gnomeicontheme = throw "gnome2.gnomeicontheme has been removed, please use top-level gnome-icon-theme";
-  gnome_common = throw "gnome2.gnome_common has been removed, please use top-level gnome-common";
-
-  GConf = throw "gnome2.GConf has been removed as it was long deprecated upstream. Consider using gsettings and dconf instead."; # 2026-07-23
-  gnome-common = throw "gnome2.gnome-common has been removed as it was deprecated upstream and unused in Nixpkgs"; # Added 2026-07-23
-  gnome_mime_data = throw "gnome2.gnome_mime_data has been removed as it was unused in Nixpkgs"; # 2026-07-23
-  gnome_python = throw "gnome2.gnome_python has been removed"; # 2023-01-14
-  gnome_python_desktop = throw "gnome2.gnome_python_desktop has been removed"; # 2023-01-14
-  gnome_vfs = throw "gnome2.gnome_vfs has been removed"; # 2024-06-27
-  gtkhtml = throw "gnome2.gtkhtml has been removed"; # 2023-01-15
-  gtkhtml4 = throw "gnome2.gtkhtml4 has been removed"; # 2023-01-15
-  libart_lgpl = throw "gnome2.libart_lpl has been removed as it was deprecated upstream and unused in Nixpkgs"; # 2026-07-23
-  libbonobo = throw "gnome2.libbonobo has been removed"; # 2024-06-27
-  libbonoboui = throw "gnome2.libbonoboui has been removed"; # 2024-06-27
-  libglade = throw "gnome2.libglade has been removed as it has been archived upstream since January 2010"; # 2026-07-23
-  libglademm = throw "gnome2.libglademm has been removed"; # 2022-01-15
-  libgnomecanvas = throw "gnome2.libgnomecanvas has been removed as it has been archived upstream since April 2012"; # 2026-07-23
-  libgnomecanvasmm = throw "gnome2.libgnomecanvasmm has been removed"; # 2022-01-15
-  libgnomecups = throw "gnome2.libgnomecups has been removed"; # 2023-01-15
-  libgnomeprint = throw "gnome2.libgnomeprint has been removed"; # 2023-01-15
-  libgnomeprintui = throw "gnome2.libgnomeprintui has been removed"; # 2023-01-15
-  libgnome = throw "gnome2.libgnome has been removed"; # 2024-06-27
-  libgnomeui = throw "gnome2.libgnomeui has been removed"; # 2024-06-27
-  libgtkhtml = throw "gnome2.libgtkhtml has been removed"; # 2023-01-15
-  libgtksourceview = throw "gnome2.libgtksourceview has been removed as it was unmaintained upstream and depended on the deprecated GTK2 engine. Consider using gtksourceview3, gtksourceview4, or gtksourceview5 instead."; # 2026-07-23
-  libIDL = throw "gnome2.libIDL has been removed as it has been archived upstream since July 2014"; # 2026-07-23
-  ORBit2 = throw "gnome2.ORBit2 has been removed as it has been archived upstream since July 2016"; # 2026-07-23
-  python_rsvg = throw "gnome2.python_rsvg has been removed"; # 2023-01-14
-}
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index f413d9b198a3..1a00a462b014 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -175,7 +175,7 @@ let
           inherit (scope) ghc buildHaskellPackages;
         };
     in
-    ps // ps.gnome2 // { inherit stdenv; } // scopeSpliced;
+    ps // { inherit stdenv; } // scopeSpliced;
   defaultScope = mkScope self;
   callPackage = drv: args: callPackageWithScope defaultScope drv args;
 
diff --git a/pkgs/development/idris-modules/default.nix b/pkgs/development/idris-modules/default.nix
index b79ff9af9bbe..a751fc0462b2 100644
--- a/pkgs/development/idris-modules/default.nix
+++ b/pkgs/development/idris-modules/default.nix
@@ -15,7 +15,7 @@ let
       overrideScope = f: callPackageWithScope (mkScope (fix' (extends f scope.__unfix__))) drv args;
     };
 
-  mkScope = scope: pkgs // pkgs.gnome2 // scope;
+  mkScope = scope: pkgs // scope;
 
   idrisPackages =
     self:
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 030eceafdd3c..62aeda4b84a0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -995,6 +995,16 @@ mapAliases {
   gnatcoll-zlib = throw "'gnatcoll-zlib' has been renamed to/replaced by 'gnatPackages.gnatcoll-zlib'"; # Converted to throw 2025-10-27
   gnatinspect = throw "'gnatinspect' has been renamed to/replaced by 'gnatPackages.gnatinspect'"; # Converted to throw 2025-10-27
   gnaural = throw "'gnaural' has been removed due to lack of maintenance and relying on gtk2. Consider using 'sbagen' instead"; # Added 2026-05-22
+  gnome2.GConf = throw "gnome2.GConf has been removed as it was long deprecated upstream. Consider using gsettings and dconf instead."; # Added 2026-07-23
+  gnome2.gnome-common = throw "gnome2.gnome-common has been removed as it was deprecated upstream and unused in Nixpkgs"; # Added 2026-07-23
+  gnome2.gnome_mime_data = throw "gnome2.gnome_mime_data has been removed as it was unused in Nixpkgs"; # Added 2026-07-23
+  gnome2.gtkglext = warnAlias "'gnome2.gtkglext' has been renamed to 'gtkglext'" gtkglext; # Added 2026-07-23
+  gnome2.libart_lgpl = throw "gnome2.libart_lpl has been removed as it was deprecated upstream and unused in Nixpkgs"; # Added 2026-07-23
+  gnome2.libglade = throw "gnome2.libglade has been removed as it has been archived upstream since January 2010"; # Added 2026-07-23
+  gnome2.libgnomecanvas = throw "gnome2.libgnomecanvas has been removed as it has been archived upstream since April 2012"; # Added 2026-07-23
+  gnome2.libgtksourceview = throw "gnome2.libgtksourceview has been removed as it was unmaintained upstream and depended on the deprecated GTK2 engine. Consider using gtksourceview3, gtksourceview4, or gtksourceview5 instead."; # Added 2026-07-23
+  gnome2.libIDL = throw "gnome2.libIDL has been removed as it has been archived upstream since July 2014"; # Added 2026-07-23
+  gnome2.ORBit2 = throw "gnome2.ORBit2 has been removed as it has been archived upstream since July 2016"; # Added 2026-07-23
   gnome-bluetooth_1_0 = throw "'gnome-bluetooth_1_0' has been removed as it is unmaintained upstream"; # Added 2026-03-09
   gnome-firmware-updater = throw "'gnome-firmware-updater' has been renamed to/replaced by 'gnome-firmware'"; # Converted to throw 2025-10-27
   gnome-icon-theme = throw "'gnome-icon-theme' has been removed because it is unmaintained upstream and depends on GTK 2."; # Added 2026-07-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f14e07a0526..3887662cba09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10162,8 +10162,6 @@ with pkgs;
     }
   );
 
-  gnome2 = recurseIntoAttrs (callPackage ../desktops/gnome-2 { });
-
   gnome = recurseIntoAttrs (callPackage ../desktops/gnome { });
 
   inherit (callPackage ../desktops/gnome/extensions { })
