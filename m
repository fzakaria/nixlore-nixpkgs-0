From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] kdePackages: Gear 26.08.3 -> 26.12.0
Date: Thu, 10 Dec 2026 17:36:20 +0000
Message-ID: <600436.patch.b267577b475c@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/b267577b475c3a1051f91f733a9840ed932663ad
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/akonadi-search/default.nix |    2 +-
 pkgs/kde/gear/angelfish/default.nix      |    2 +-
 pkgs/kde/gear/default.nix                |    1 -
 pkgs/kde/gear/kcalutils/default.nix      |    4 -
 pkgs/kde/gear/kdeconnect-kde/default.nix |   11 -
 pkgs/kde/gear/kdenlive/default.nix       |    8 +
 pkgs/kde/gear/kleopatra/default.nix      |    6 +-
 pkgs/kde/gear/krdc/default.nix           |    8 +
 pkgs/kde/gear/ktnef/default.nix          |    7 +-
 pkgs/kde/gear/ktorrent/default.nix       |    2 +
 pkgs/kde/gear/kwave/default.nix          |    2 +
 pkgs/kde/generated/dependencies.json     |  197 ++-
 pkgs/kde/generated/licenses.json         |   36 +-
 pkgs/kde/generated/projects.json         |  884 ++++++++++++-
 pkgs/kde/generated/sources/gear.json     | 1511 +++++++++++-----------
 15 files changed, 1830 insertions(+), 851 deletions(-)
 delete mode 100644 pkgs/kde/gear/kcalutils/default.nix

diff --git a/pkgs/kde/gear/akonadi-search/default.nix b/pkgs/kde/gear/akonadi-search/default.nix
index 66ebc5ba9c18..3d84fd581940 100644
--- a/pkgs/kde/gear/akonadi-search/default.nix
+++ b/pkgs/kde/gear/akonadi-search/default.nix
@@ -16,7 +16,7 @@ mkKdeDerivation rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version cargoRoot;
     src = sources.${pname};
-    hash = "sha256-F9m2+WSrxjQgFDJ+//GCnMvzUD6734IGqnw7sRYIwTU=";
+    hash = "sha256-ew0rjW7+OJsDUgx3uX5UtZLOw3EmqSyYhsqiHy8SYXI=";
   };
 
   extraNativeBuildInputs = [
diff --git a/pkgs/kde/gear/angelfish/default.nix b/pkgs/kde/gear/angelfish/default.nix
index f4dce5484f57..19a0c5ec541b 100644
--- a/pkgs/kde/gear/angelfish/default.nix
+++ b/pkgs/kde/gear/angelfish/default.nix
@@ -16,7 +16,7 @@ mkKdeDerivation rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version;
     src = sources.${pname};
-    hash = "sha256-XbFbS8zNcrj8T2Av67f9JFAgheso9WW6flr3FabhL4I=";
+    hash = "sha256-6lQNx7NOfshMoZTrHr4BmiPLQ8jv6QiJdZbOClzxvnE=";
   };
 
   extraNativeBuildInputs = [
diff --git a/pkgs/kde/gear/default.nix b/pkgs/kde/gear/default.nix
index e41fcc5285d8..8fa286dc242d 100644
--- a/pkgs/kde/gear/default.nix
+++ b/pkgs/kde/gear/default.nix
@@ -72,7 +72,6 @@
   kbruch = callPackage ./kbruch { };
   kcachegrind = callPackage ./kcachegrind { };
   kcalc = callPackage ./kcalc { };
-  kcalutils = callPackage ./kcalutils { };
   kcharselect = callPackage ./kcharselect { };
   kclock = callPackage ./kclock { };
   kcolorchooser = callPackage ./kcolorchooser { };
diff --git a/pkgs/kde/gear/kcalutils/default.nix b/pkgs/kde/gear/kcalutils/default.nix
deleted file mode 100644
index 38f9951477c9..000000000000
--- a/pkgs/kde/gear/kcalutils/default.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ mkKdeDerivation }:
-mkKdeDerivation {
-  pname = "kcalutils";
-}
diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
index 51a146c40d9b..8a34ac56f301 100644
--- a/pkgs/kde/gear/kdeconnect-kde/default.nix
+++ b/pkgs/kde/gear/kdeconnect-kde/default.nix
@@ -12,7 +12,6 @@
   libei,
   libevdev,
   libfakekey,
-  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "kdeconnect-kde";
@@ -21,16 +20,6 @@ mkKdeDerivation {
     (replaceVars ./hardcode-sshfs-path.patch {
       sshfs = lib.getExe sshfs;
     })
-
-    # backport fixes for udev rule install path
-    (fetchpatch {
-      url = "https://invent.kde.org/network/kdeconnect-kde/-/commit/a0d71485a540270421261e05cbe9102a0031ec34.diff";
-      hash = "sha256-Klfz3a4AfUMNGWqk/E8xqRvqg7Wn0PrB9+aYmUHoNGM=";
-    })
-    (fetchpatch {
-      url = "https://invent.kde.org/network/kdeconnect-kde/-/commit/e00d56efce0409a4a7905f7f105d06d5c96031d0.diff";
-      hash = "sha256-nRaQSR/jKHgaiSmrJaYNqSI0Hd2QmtwHWUZY8TeL/2Y=";
-    })
   ];
 
   # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index 8db1e6a43563..0b2cac5cb2bf 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -17,6 +17,7 @@
   opentimelineio,
   frei0r,
   qtimageformats,
+  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "kdenlive";
@@ -26,6 +27,13 @@ mkKdeDerivation {
       inherit mlt glaxnimate;
       ffmpeg = ffmpeg-full;
     })
+
+    # Restore change from 26.08 that allows skipping qmllint
+    # FIXME: why did it disappear?
+    (fetchpatch {
+      url = "https://invent.kde.org/multimedia/kdenlive/-/commit/ef54398259f2af1d29095a798cab48ca4c52f141.diff";
+      hash = "sha256-/h7LfMBackdbWPNc10Baaa1gWg2LjnHfMwal26AVTtU=";
+    })
   ];
 
   extraCmakeFlags = [
diff --git a/pkgs/kde/gear/kleopatra/default.nix b/pkgs/kde/gear/kleopatra/default.nix
index da0113fb5b71..b729bf186c8c 100644
--- a/pkgs/kde/gear/kleopatra/default.nix
+++ b/pkgs/kde/gear/kleopatra/default.nix
@@ -1,15 +1,11 @@
 {
   mkKdeDerivation,
   shared-mime-info,
-  akonadi-mime,
   kdsingleapplication,
 }:
 mkKdeDerivation {
   pname = "kleopatra";
 
   extraNativeBuildInputs = [ shared-mime-info ];
-  extraBuildInputs = [
-    akonadi-mime
-    kdsingleapplication
-  ];
+  extraBuildInputs = [ kdsingleapplication ];
 }
diff --git a/pkgs/kde/gear/krdc/default.nix b/pkgs/kde/gear/krdc/default.nix
index d0f1c442603e..4b50c72f6cf6 100644
--- a/pkgs/kde/gear/krdc/default.nix
+++ b/pkgs/kde/gear/krdc/default.nix
@@ -3,10 +3,13 @@
   pkg-config,
   shared-mime-info,
   qtwayland,
+  kscreen,
   libssh,
   libvncserver,
   freerdp,
   fuse3,
+  spice-glib,
+  spice-protocol,
 }:
 mkKdeDerivation {
   pname = "krdc";
@@ -18,10 +21,15 @@ mkKdeDerivation {
 
   extraBuildInputs = [
     qtwayland
+
+    kscreen
+
     libssh
     libvncserver
     freerdp
     fuse3
+    spice-glib
+    spice-protocol
   ];
 
   meta.mainProgram = "krdc";
diff --git a/pkgs/kde/gear/ktnef/default.nix b/pkgs/kde/gear/ktnef/default.nix
index 9d4f0c51afd3..81bd5c70b616 100644
--- a/pkgs/kde/gear/ktnef/default.nix
+++ b/pkgs/kde/gear/ktnef/default.nix
@@ -1,9 +1,4 @@
-{
-  mkKdeDerivation,
-  kcalutils,
-}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "ktnef";
-
-  extraBuildInputs = [ kcalutils ];
 }
diff --git a/pkgs/kde/gear/ktorrent/default.nix b/pkgs/kde/gear/ktorrent/default.nix
index ae1d8aedfdf3..74e810d29651 100644
--- a/pkgs/kde/gear/ktorrent/default.nix
+++ b/pkgs/kde/gear/ktorrent/default.nix
@@ -1,5 +1,6 @@
 {
   mkKdeDerivation,
+  qtmultimedia,
   qtwebengine,
   taglib,
   libmaxminddb,
@@ -8,6 +9,7 @@ mkKdeDerivation {
   pname = "ktorrent";
 
   extraBuildInputs = [
+    qtmultimedia
     qtwebengine
     taglib
     libmaxminddb
diff --git a/pkgs/kde/gear/kwave/default.nix b/pkgs/kde/gear/kwave/default.nix
index e7fbff9937ca..ae4042366741 100644
--- a/pkgs/kde/gear/kwave/default.nix
+++ b/pkgs/kde/gear/kwave/default.nix
@@ -15,6 +15,7 @@
   libpulseaudio,
   libsamplerate,
   libvorbis,
+  taglib,
 }:
 mkKdeDerivation {
   pname = "kwave";
@@ -34,5 +35,6 @@ mkKdeDerivation {
     libpulseaudio
     libsamplerate
     libvorbis
+    taglib
   ];
 }
diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index b25200564e21..54bb195636eb 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -31,7 +31,6 @@
       "akonadi-mime",
       "extra-cmake-modules",
       "kcalendarcore",
-      "kcalutils",
       "kcontacts",
       "kcrash",
       "kdbusaddons",
@@ -86,6 +85,7 @@
       "knotifications",
       "knotifyconfig",
       "ktextaddons",
+      "kunifiedpush",
       "kwallet",
       "kwindowsystem",
       "libkgapi",
@@ -155,7 +155,8 @@
       "libkdepim",
       "messagelib",
       "pimcommon",
-      "plasma-activities"
+      "plasma-activities",
+      "qtkeychain"
     ],
     "alkimia": [
       "extra-cmake-modules",
@@ -346,8 +347,6 @@
     ],
     "aura-browser": [
       "kcmutils",
-      "kcodecs",
-      "kcompletion",
       "kconfig",
       "kconfigwidgets",
       "kcoreaddons",
@@ -357,12 +356,7 @@
       "kjobwidgets",
       "knotifications",
       "kpackage",
-      "kservice",
-      "kwidgetsaddons",
-      "kwindowsystem",
-      "libplasma",
-      "plasma-workspace",
-      "solid"
+      "kservice"
     ],
     "aurorae": [
       "extra-cmake-modules",
@@ -426,6 +420,14 @@
       "kwindowsystem",
       "kxmlgui"
     ],
+    "bigscreen-ui": [
+      "extra-cmake-modules",
+      "kcolorscheme",
+      "kcoreaddons",
+      "ki18n",
+      "kirigami",
+      "qqc2-desktop-style"
+    ],
     "blinken": [
       "extra-cmake-modules",
       "kcrash",
@@ -445,6 +447,7 @@
       "kconfig",
       "kconfigwidgets",
       "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
       "kdoctools",
       "ki18n",
@@ -517,11 +520,11 @@
       "akonadi-calendar",
       "extra-cmake-modules",
       "kcalendarcore",
-      "kcalutils",
       "kholidays",
+      "kiconthemes",
       "kidentitymanagement",
       "kmime",
-      "ktextaddons"
+      "ktexttemplate"
     ],
     "calindori": [
       "extra-cmake-modules",
@@ -558,6 +561,7 @@
       "kwidgetsaddons",
       "kwindowsystem",
       "kxmlgui",
+      "qrtfreader",
       "sonnet",
       "threadweaver"
     ],
@@ -636,7 +640,7 @@
     "crow-translate": [
       "extra-cmake-modules",
       "kiconthemes",
-      "kwayland"
+      "kwindowsystem"
     ],
     "cxx-kde-frameworks": [
       "extra-cmake-modules",
@@ -744,11 +748,17 @@
       "kconfig",
       "kcoreaddons",
       "kcrash",
+      "kdeclarative",
       "kdoctools",
       "ki18n",
       "kio",
       "kirigami"
     ],
+    "dragon-media-backend": [
+      "kio",
+      "libkcddb",
+      "qcoro"
+    ],
     "drawy": [
       "extra-cmake-modules",
       "kconfig",
@@ -796,6 +806,7 @@
       "extra-cmake-modules"
     ],
     "elisa": [
+      "dragon-media-backend",
       "extra-cmake-modules",
       "kcodecs",
       "kcolorscheme",
@@ -821,13 +832,23 @@
       "ki18n",
       "kirigami"
     ],
+    "encore-music": [
+      "bigscreen-ui",
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "kcrash",
+      "kdbusaddons",
+      "kfilemetadata",
+      "ki18n",
+      "kirigami"
+    ],
     "eventviews": [
       "akonadi",
       "akonadi-calendar",
       "calendarsupport",
       "extra-cmake-modules",
       "kcalendarcore",
-      "kcalutils",
       "kcolorscheme",
       "kdiagram",
       "libkdepim"
@@ -951,6 +972,7 @@
     "grantleetheme": [
       "extra-cmake-modules",
       "kcolorscheme",
+      "kcoreaddons",
       "kguiaddons",
       "ki18n",
       "kiconthemes",
@@ -1034,7 +1056,6 @@
       "eventviews",
       "extra-cmake-modules",
       "kcalendarcore",
-      "kcalutils",
       "kdiagram",
       "kguiaddons",
       "kidentitymanagement",
@@ -1138,6 +1159,10 @@
       "libkcddb",
       "solid"
     ],
+    "kaccountautoconfig": [
+      "extra-cmake-modules",
+      "kcoreaddons"
+    ],
     "kaccounts-integration": [
       "accounts-qt",
       "extra-cmake-modules",
@@ -1208,6 +1233,7 @@
       "kcrash",
       "kdbusaddons",
       "kdoctools",
+      "kglobalaccel",
       "ki18n",
       "kiconthemes",
       "kio",
@@ -1256,7 +1282,6 @@
       "akonadi-mime",
       "extra-cmake-modules",
       "kcalendarcore",
-      "kcalutils",
       "kcodecs",
       "kcompletion",
       "kconfig",
@@ -1602,11 +1627,9 @@
       "extra-cmake-modules"
     ],
     "kcalutils": [
-      "breeze-icons",
       "extra-cmake-modules",
       "kcalendarcore",
-      "kidentitymanagement",
-      "ktexttemplate"
+      "ki18n"
     ],
     "kcgroups": [
       "extra-cmake-modules"
@@ -1677,8 +1700,14 @@
     ],
     "kconfigeditor": [
       "extra-cmake-modules",
+      "kcmutils",
       "kconfig",
+      "kconfigwidgets",
       "kcoreaddons",
+      "kcrash",
+      "kdeclarative",
+      "ki18n",
+      "kiconthemes",
       "kirigami"
     ],
     "kconfigwidgets": [
@@ -1795,6 +1824,7 @@
       "kcoreaddons",
       "kcrash",
       "kdbusaddons",
+      "kdoctools",
       "ki18n",
       "kiconthemes",
       "kitemviews",
@@ -1913,7 +1943,6 @@
       "incidenceeditor",
       "kaddressbook",
       "kcalendarcore",
-      "kcalutils",
       "kcmutils",
       "kcolorscheme",
       "kconfig",
@@ -1929,12 +1958,12 @@
       "kio",
       "kitinerary",
       "kmailtransport",
+      "knotifications",
       "kparts",
       "kpimtextedit",
       "kpkpass",
       "ktextaddons",
       "ktexttemplate",
-      "ktnef",
       "kxmlgui",
       "libgravatar",
       "libkdepim",
@@ -1954,7 +1983,6 @@
       "akonadi-mime",
       "extra-cmake-modules",
       "kcalendarcore",
-      "kcalutils",
       "kcmutils",
       "kcodecs",
       "kconfig",
@@ -2724,13 +2752,18 @@
     ],
     "kirigami-gallery": [
       "extra-cmake-modules",
+      "kcoreaddons",
+      "ki18n",
       "kirigami",
       "kitemmodels"
     ],
     "kirigami-workbench": [
       "extra-cmake-modules",
+      "karchive",
       "kcoreaddons",
       "ki18n",
+      "kiconthemes",
+      "kpackage",
       "ktexteditor",
       "kxmlgui"
     ],
@@ -2822,6 +2855,7 @@
       "qtkeychain"
     ],
     "kleopatra": [
+      "akonadi-mime",
       "extra-cmake-modules",
       "kcmutils",
       "kcodecs",
@@ -2931,7 +2965,6 @@
       "extra-cmake-modules",
       "kbookmarks",
       "kcalendarcore",
-      "kcalutils",
       "kcmutils",
       "kconfig",
       "kconfigwidgets",
@@ -3001,9 +3034,12 @@
       "kdoctools",
       "ki18n",
       "kiconthemes",
+      "kitemviews",
+      "knotifications",
       "knotifyconfig",
       "ktextaddons",
-      "kxmlgui"
+      "kxmlgui",
+      "syntax-highlighting"
     ],
     "kmenuedit": [
       "extra-cmake-modules",
@@ -3339,6 +3375,7 @@
       "ki18n",
       "kirigami",
       "kirigami-addons",
+      "kitemmodels",
       "knotifications",
       "kosmindoormap",
       "qqc2-desktop-style"
@@ -3502,7 +3539,6 @@
       "extra-cmake-modules",
       "incidenceeditor",
       "kcalendarcore",
-      "kcalutils",
       "kcmutils",
       "kconfig",
       "kcontacts",
@@ -3579,7 +3615,6 @@
       "kxmlgui",
       "libkdcraw",
       "marble",
-      "phonon",
       "purpose"
     ],
     "kpimtextedit": [
@@ -3802,6 +3837,7 @@
       "kconfig",
       "kcoreaddons",
       "kdoctools",
+      "kglobalaccel",
       "kguiaddons",
       "ki18n",
       "kiconthemes",
@@ -3971,6 +4007,7 @@
       "extra-cmake-modules",
       "kconfig",
       "kcrash",
+      "kdbusaddons",
       "kguiaddons",
       "ki18n",
       "knewstuff",
@@ -4061,8 +4098,10 @@
       "kiconthemes",
       "kio",
       "kitemviews",
+      "knotifications",
       "kservice",
       "ktextwidgets",
+      "kwidgetsaddons",
       "qtkeychain",
       "sonnet",
       "syntax-highlighting"
@@ -4149,7 +4188,6 @@
       "kparts",
       "kplotting",
       "kstatusnotifieritem",
-      "ktextwidgets",
       "kxmlgui",
       "libktorrent",
       "syndication"
@@ -4342,6 +4380,26 @@
       "kholidays",
       "ki18n"
     ],
+    "kwi": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "kdbusaddons",
+      "kguiaddons",
+      "ki18n",
+      "kio",
+      "kirigami",
+      "kirigami-addons",
+      "kirigami-app-components",
+      "kitemmodels",
+      "knotifications",
+      "kparts",
+      "kpty",
+      "kwidgetsaddons",
+      "kwindowsystem",
+      "kxmlgui",
+      "qqc2-desktop-style"
+    ],
     "kwidgetsaddons": [
       "extra-cmake-modules"
     ],
@@ -4531,7 +4589,6 @@
       "extra-cmake-modules",
       "kcodecs",
       "kcolorscheme",
-      "kcompletion",
       "kconfig",
       "kcoreaddons",
       "ki18n",
@@ -4689,6 +4746,7 @@
       "kmailtransport",
       "kmime",
       "libkdepim",
+      "libkleo",
       "mailimporter",
       "messagelib",
       "pimcommon",
@@ -4701,6 +4759,19 @@
       "kmime",
       "pimcommon"
     ],
+    "maki": [
+      "extra-cmake-modules",
+      "kcoreaddons",
+      "kdbusaddons",
+      "kfilemetadata",
+      "ki18n",
+      "kiconthemes",
+      "kio",
+      "kirigami",
+      "kirigami-addons",
+      "mpvqt",
+      "syntax-highlighting"
+    ],
     "mankalaengine": [
       "extra-cmake-modules",
       "ki18n"
@@ -4840,11 +4911,11 @@
       "akonadi-calendar",
       "extra-cmake-modules",
       "kcalendarcore",
-      "kconfigwidgets",
       "kcontacts",
       "kcrash",
       "kdepim-runtime",
       "kholidays",
+      "ki18n",
       "kirigami",
       "kirigami-addons",
       "kmime",
@@ -4852,6 +4923,7 @@
       "kxmlgui",
       "mailcommon",
       "mimetreeparser",
+      "purpose",
       "qqc2-desktop-style"
     ],
     "messagelib": [
@@ -4886,6 +4958,7 @@
     "mimetreeparser": [
       "extra-cmake-modules",
       "kcalendarcore",
+      "kcoreaddons",
       "kio",
       "kirigami",
       "kmbox",
@@ -4915,12 +4988,14 @@
       "kcolorscheme",
       "kconfig",
       "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
       "ki18n",
       "kiconthemes",
       "kio",
       "kirigami",
       "kirigami-addons",
+      "kirigami-app-components",
       "kitemmodels",
       "knotifications",
       "kquickcharts",
@@ -4984,6 +5059,7 @@
       "karchive",
       "kbookmarks",
       "kcolorscheme",
+      "kcrash",
       "kdegraphics-mobipocket",
       "ki18n",
       "kio",
@@ -4996,6 +5072,12 @@
       "purpose",
       "threadweaver"
     ],
+    "openqa-needler": [
+      "extra-cmake-modules",
+      "ki18n",
+      "kirigami",
+      "kirigami-addons"
+    ],
     "optiimage": [
       "extra-cmake-modules",
       "kcoreaddons",
@@ -5189,23 +5271,12 @@
       "sonnet"
     ],
     "plank-player": [
-      "kcmutils",
-      "kcodecs",
-      "kcompletion",
+      "bigscreen-ui",
+      "extra-cmake-modules",
       "kconfig",
-      "kconfigwidgets",
-      "kcoreaddons",
-      "kdeclarative",
       "ki18n",
       "kio",
-      "kjobwidgets",
-      "knotifications",
-      "kservice",
-      "kwidgetsaddons",
-      "kwindowsystem",
-      "libplasma",
-      "plasma-workspace",
-      "solid"
+      "kirigami"
     ],
     "plasma-activities": [
       "extra-cmake-modules",
@@ -5851,6 +5922,7 @@
       "kiconthemes",
       "kirigami",
       "kirigami-addons",
+      "purpose",
       "qqc2-desktop-style"
     ],
     "purpose": [
@@ -5901,6 +5973,7 @@
     ],
     "qrca": [
       "extra-cmake-modules",
+      "kconfig",
       "kcontacts",
       "kcoreaddons",
       "kcrash",
@@ -5917,6 +5990,13 @@
     "qrtfreader": [
       "extra-cmake-modules"
     ],
+    "qt-flatpak-integration": [
+      "extra-cmake-modules"
+    ],
+    "qtcurve": [
+      "extra-cmake-modules",
+      "ki18n"
+    ],
     "qxmpp": [
       "extra-cmake-modules"
     ],
@@ -6092,6 +6172,8 @@
       "ki18n",
       "kiconthemes",
       "kio",
+      "kirigami",
+      "kirigami-addons",
       "kitemviews",
       "knewstuff",
       "knotifyconfig",
@@ -6198,6 +6280,10 @@
       "ktextwidgets",
       "kxmlgui"
     ],
+    "stopmotion": [
+      "extra-cmake-modules",
+      "karchive"
+    ],
     "subtitlecomposer": [
       "breeze-icons",
       "extra-cmake-modules",
@@ -6426,6 +6512,29 @@
       "ki18n",
       "kirigami"
     ],
+    "workspace-mcp-server": [
+      "extra-cmake-modules",
+      "kcmutils",
+      "kconfig",
+      "kcoreaddons",
+      "kcrash",
+      "kdbusaddons",
+      "ki18n",
+      "ktextaddons"
+    ],
+    "workspace-recovery-assistant": [
+      "kconfig",
+      "kcoreaddons",
+      "kdoctools",
+      "ki18n",
+      "knotifications",
+      "ktextaddons",
+      "libkscreen",
+      "libplasma",
+      "networkmanager-qt",
+      "pulseaudio-qt",
+      "solid"
+    ],
     "xdg-desktop-portal-kde": [
       "extra-cmake-modules",
       "kauth",
@@ -6504,5 +6613,5 @@
       "kwindowsystem"
     ]
   },
-  "version": "8d0272c8"
+  "version": "4e61d41d"
 }
\ No newline at end of file
diff --git a/pkgs/kde/generated/licenses.json b/pkgs/kde/generated/licenses.json
index ea965aa27596..de629fa7d2d4 100644
--- a/pkgs/kde/generated/licenses.json
+++ b/pkgs/kde/generated/licenses.json
@@ -99,7 +99,8 @@
     "GPL-2.0-or-later",
     "LGPL-2.0-or-later",
     "LicenseRef-Qt-Commercial-exception-1.0",
-    "MIT"
+    "MIT",
+    "Qt-Commercial-exception-1.0"
   ],
   "alligator": [
     "BSD-2-Clause",
@@ -129,6 +130,7 @@
     "MIT"
   ],
   "arianna": [
+    "Apache-2.0",
     "BSD-2-Clause",
     "BSD-3-Clause",
     "CC-BY-SA-4.0",
@@ -143,7 +145,8 @@
     "LGPL-3.0-or-later",
     "LicenseRef-KDE-Accepted-GPL",
     "LicenseRef-KDE-Accepted-LGPL",
-    "MIT"
+    "MIT",
+    "OFL-1.1"
   ],
   "ark": [
     "BSD-2-Clause",
@@ -328,7 +331,6 @@
     "LGPL-2.0-or-later"
   ],
   "calligra": [
-    "BSD-2-Clause",
     "BSD-3-Clause",
     "BSL-1.0",
     "CC0-1.0",
@@ -392,8 +394,11 @@
     "CC0-1.0",
     "GPL-2.0-only",
     "GPL-3.0-only",
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
     "LGPL-3.0-or-later",
-    "LicenseRef-KDE-Accepted-GPL"
+    "LicenseRef-KDE-Accepted-GPL",
+    "LicenseRef-KDE-Accepted-LGPL"
   ],
   "drkonqi": [
     "BSD-2-Clause",
@@ -748,13 +753,6 @@
     "LicenseRef-KDE-Accepted-LGPL",
     "MIT"
   ],
-  "kcalutils": [
-    "BSD-3-Clause",
-    "CC0-1.0",
-    "LGPL-2.0-or-later",
-    "LGPL-2.1-or-later",
-    "MIT"
-  ],
   "kcharselect": [
     "BSD-3-Clause",
     "CC0-1.0",
@@ -832,7 +830,9 @@
     "LicenseRef-KDE-Accepted-LGPL"
   ],
   "kcontacts": [
+    "BSD-2-Clause",
     "BSD-3-Clause",
+    "CC-BY-SA-4.0",
     "CC0-1.0",
     "LGPL-2.0-or-later"
   ],
@@ -915,6 +915,7 @@
   ],
   "kdebugsettings": [
     "BSD-3-Clause",
+    "CC-BY-SA-4.0",
     "CC0-1.0",
     "LGPL-2.0-or-later",
     "MIT"
@@ -992,6 +993,7 @@
     "GPL-2.0-only",
     "GPL-3.0-only",
     "GPL-3.0-or-later",
+    "LGPL-2.1-or-later",
     "LGPL-3.0-only",
     "LGPL-3.0-or-later",
     "LicenseRef-KDE-Accepted-GPL",
@@ -1157,6 +1159,7 @@
     "BSD-2-Clause",
     "BSD-3-Clause",
     "CC-BY-4.0",
+    "CC-BY-SA-4.0",
     "CC0-1.0",
     "FSFAP",
     "GPL-2.0-or-later",
@@ -1346,7 +1349,8 @@
     "LGPL-2.1-only",
     "LGPL-2.1-or-later",
     "LGPL-3.0-only",
-    "LicenseRef-KDE-Accepted-LGPL"
+    "LicenseRef-KDE-Accepted-LGPL",
+    "MIT"
   ],
   "kimagemapeditor": [
     "CC0-1.0"
@@ -1715,6 +1719,7 @@
     "CC-BY-SA-4.0",
     "CC0-1.0",
     "GPL-3.0-or-later",
+    "LGPL-2.0-or-later",
     "LGPL-3.0-or-later"
   ],
   "konqueror": [
@@ -1904,6 +1909,7 @@
     "MIT"
   ],
   "krdc": [
+    "BSD-2-Clause",
     "BSD-3-Clause",
     "CC0-1.0",
     "GPL-2.0-or-later",
@@ -2064,7 +2070,10 @@
   ],
   "kteatime": [
     "CC0-1.0",
-    "GPL-2.0-or-later"
+    "GPL-2.0-only",
+    "GPL-2.0-or-later",
+    "GPL-3.0-only",
+    "LicenseRef-KDE-Accepted-GPL"
   ],
   "ktexteditor": [
     "BSD-2-Clause",
@@ -2191,6 +2200,7 @@
   ],
   "kwave": [
     "BSD-2-Clause",
+    "BSD-3-Clause",
     "CC0-1.0",
     "GPL-2.0-or-later"
   ],
diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index 52356ed3073a..84483d7acb77 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -404,8 +404,8 @@
   "aura-browser": {
     "description": "Browser for a fully immersed Big Screen experience allowing you to navigate the world wide web using just your remote control",
     "name": "aura-browser",
-    "project_path": "workspace/aura-browser",
-    "repo_path": "plasma/aura-browser"
+    "project_path": "plasma-bigscreen/aura-browser",
+    "repo_path": "plasma-bigscreen/aura-browser"
   },
   "aurorae": {
     "description": "Aurorae is a themeable window decoration for KWin",
@@ -479,6 +479,12 @@
     "project_path": "utils/bigscreen-platform-skill",
     "repo_path": "plasma-bigscreen/bigscreen-platform-skill"
   },
+  "bigscreen-ui": {
+    "description": "Bigscreen UI provides reusable Qt Quick components designed for applications targeting Bigscreen platforms",
+    "name": "bigscreen-ui",
+    "project_path": "libraries/bigscreen-ui",
+    "repo_path": "libraries/bigscreen-ui"
+  },
   "binschema": {
     "description": "Code generator that produces code to read Microsoft Office files",
     "name": "binschema",
@@ -959,6 +965,12 @@
     "project_path": "kdemultimedia/dragon",
     "repo_path": "multimedia/dragon"
   },
+  "dragon-media-backend": {
+    "description": "Qt C++ library intended for desktop music players",
+    "name": "dragon-media-backend",
+    "project_path": "libraries/dragon-media-backend",
+    "repo_path": "libraries/dragon-media-backend"
+  },
   "drawy": {
     "description": "Your handy, infinite brainstorming tool!",
     "name": "drawy",
@@ -983,6 +995,12 @@
     "project_path": "sysadmin/dummy",
     "repo_path": "sysadmin/dummy"
   },
+  "ebook-tools": {
+    "description": "Tooling to handle ebook files",
+    "name": "ebook-tools",
+    "project_path": "libs/ebook-tools",
+    "repo_path": "libraries/ebook-tools"
+  },
   "ebookreader": {
     "description": "This project aims at providing a cross-platform e-book reader adapted for touch screens by using Qt/QML for its frontend and okular core library for its backend",
     "name": "ebookreader",
@@ -1019,12 +1037,24 @@
     "project_path": "kdesupport/emerge-history",
     "repo_path": "unmaintained/emerge-history"
   },
+  "encore-music": {
+    "description": "Music player for Plasma Bigscreen",
+    "name": "encore-music",
+    "project_path": "plasma-bigscreen/encore-music",
+    "repo_path": "plasma-bigscreen/encore-music"
+  },
   "etc-factory": {
     "description": "Tool for ensuring factory supplied changes apply to /etc",
     "name": "etc-factory",
     "project_path": "kde-linux/etc-factory",
     "repo_path": "kde-linux/etc-factory"
   },
+  "etc-mstack": {
+    "description": "Tools to construct and manage the /etc mstack on KDE Linux",
+    "name": "etc-mstack",
+    "project_path": "kde-linux/etc-mstack",
+    "repo_path": "kde-linux/etc-mstack"
+  },
   "eventviews": {
     "description": "Library for displaying and creating events and calendars",
     "name": "eventviews",
@@ -1067,6 +1097,18 @@
     "project_path": "kdeutils/filelight",
     "repo_path": "utilities/filelight"
   },
+  "flake8-kde-craft-blueprints": {
+    "description": "Collection of rules that check for common mistakes and best practice in blueprints for KDE Craft",
+    "name": "flake8-kde-craft-blueprints",
+    "project_path": "sdk/flake8-kde-craft-blueprints",
+    "repo_path": "sdk/flake8-kde-craft-blueprints"
+  },
+  "flatpak-installer-tooling": {
+    "description": "Tool for installing a set of Flatpaks from a declarative specification",
+    "name": "flatpak-installer-tooling",
+    "project_path": "sysadmin/flatpak-installer-tooling",
+    "repo_path": "system/flatpak-installer-tooling"
+  },
   "flatpak-kcm": {
     "description": "Flatpak Permissions Management KCM",
     "name": "flatpak-kcm",
@@ -1331,6 +1373,12 @@
     "project_path": "unmaintained/kaccessible",
     "repo_path": "unmaintained/kaccessible"
   },
+  "kaccountautoconfig": {
+    "description": "KAccountAutoconfig - A library that automatically discovers and validates mail and calendar server configurations.",
+    "name": "kaccountautoconfig",
+    "project_path": "frameworks/kaccountautoconfig",
+    "repo_path": "frameworks/kaccountautoconfig"
+  },
   "kaccounts-integration": {
     "description": "Online account management system and its Plasma integration components",
     "name": "kaccounts-integration",
@@ -3563,6 +3611,12 @@
     "project_path": "kdebindings/ruby/korundum",
     "repo_path": "unmaintained/korundum"
   },
+  "korvus": {
+    "description": "Korvus allows you to share your location and displays you and your friends on a map",
+    "name": "korvus",
+    "project_path": "kdeutils/korvus",
+    "repo_path": "utilities/korvus"
+  },
   "kosmindoormap": {
     "description": "OSM multi-floor indoor map renderer",
     "name": "kosmindoormap",
@@ -3732,7 +3786,7 @@
     "repo_path": "network/krdc"
   },
   "krdp": {
-    "description": "Library and examples for creating an RDP server.",
+    "description": "A Remote Desktop Protocol server for the KDE Plasma desktop.",
     "name": "krdp",
     "project_path": "workspace/krdp",
     "repo_path": "plasma/krdp"
@@ -4469,6 +4523,12 @@
     "project_path": "unmaintained/kwhiteboard",
     "repo_path": "unmaintained/kwhiteboard"
   },
+  "kwi": {
+    "description": "Modern and fast terminal for KDE Plasma and other desktops",
+    "name": "kwi",
+    "project_path": "utilities/kwi",
+    "repo_path": "utilities/kwi"
+  },
   "kwidgetsaddons": {
     "description": "KWidgetsAddons",
     "name": "kwidgetsaddons",
@@ -4565,18 +4625,774 @@
     "project_path": "graphics/kxstitch",
     "repo_path": "graphics/kxstitch"
   },
+  "l10n-af": {
+    "description": "Internationalization and Localization for Afrikaans",
+    "name": "l10n-af",
+    "project_path": "localization/l10n-af",
+    "repo_path": "localization/l10n-af"
+  },
+  "l10n-am": {
+    "description": "Internationalization and Localization for Amharic",
+    "name": "l10n-am",
+    "project_path": "localization/l10n-am",
+    "repo_path": "localization/l10n-am"
+  },
+  "l10n-ar": {
+    "description": "Internationalization and Localization for Arabic",
+    "name": "l10n-ar",
+    "project_path": "localization/l10n-ar",
+    "repo_path": "localization/l10n-ar"
+  },
+  "l10n-as": {
+    "description": "Internationalization and Localization for Assamese",
+    "name": "l10n-as",
+    "project_path": "localization/l10n-as",
+    "repo_path": "localization/l10n-as"
+  },
+  "l10n-ast": {
+    "description": "Internationalization and Localization for Asturian",
+    "name": "l10n-ast",
+    "project_path": "localization/l10n-ast",
+    "repo_path": "localization/l10n-ast"
+  },
+  "l10n-az": {
+    "description": "Internationalization and Localization for Azerbaijani",
+    "name": "l10n-az",
+    "project_path": "localization/l10n-az",
+    "repo_path": "localization/l10n-az"
+  },
+  "l10n-be": {
+    "description": "Internationalization and Localization for Belarusian",
+    "name": "l10n-be",
+    "project_path": "localization/l10n-be",
+    "repo_path": "localization/l10n-be"
+  },
+  "l10n-be-latin": {
+    "description": "Internationalization and Localization for Belarusian Latin",
+    "name": "l10n-be-latin",
+    "project_path": "localization/l10n-be-latin",
+    "repo_path": "localization/l10n-be-latin"
+  },
+  "l10n-bg": {
+    "description": "Internationalization and Localization for Bulgarian",
+    "name": "l10n-bg",
+    "project_path": "localization/l10n-bg",
+    "repo_path": "localization/l10n-bg"
+  },
+  "l10n-bn": {
+    "description": "Internationalization and Localization for Bengali",
+    "name": "l10n-bn",
+    "project_path": "localization/l10n-bn",
+    "repo_path": "localization/l10n-bn"
+  },
+  "l10n-bn_IN": {
+    "description": "Internationalization and Localization for Bengali - India",
+    "name": "l10n-bn_IN",
+    "project_path": "localization/l10n-bn_IN",
+    "repo_path": "localization/l10n-bn_IN"
+  },
+  "l10n-br": {
+    "description": "Internationalization and Localization for Breton",
+    "name": "l10n-br",
+    "project_path": "localization/l10n-br",
+    "repo_path": "localization/l10n-br"
+  },
+  "l10n-bs": {
+    "description": "Internationalization and Localization for Bosnian",
+    "name": "l10n-bs",
+    "project_path": "localization/l10n-bs",
+    "repo_path": "localization/l10n-bs"
+  },
+  "l10n-ca": {
+    "description": "Internationalization and Localization for Catalan",
+    "name": "l10n-ca",
+    "project_path": "localization/l10n-ca",
+    "repo_path": "localization/l10n-ca"
+  },
+  "l10n-ca-valencia": {
+    "description": "Internationalization and Localization for Catalan Valencian",
+    "name": "l10n-ca-valencia",
+    "project_path": "localization/l10n-ca-valencia",
+    "repo_path": "localization/l10n-ca-valencia"
+  },
+  "l10n-crh": {
+    "description": "Internationalization and Localization for Crimean Tatar - Turkish",
+    "name": "l10n-crh",
+    "project_path": "localization/l10n-crh",
+    "repo_path": "localization/l10n-crh"
+  },
+  "l10n-cs": {
+    "description": "Internationalization and Localization for Czech",
+    "name": "l10n-cs",
+    "project_path": "localization/l10n-cs",
+    "repo_path": "localization/l10n-cs"
+  },
+  "l10n-csb": {
+    "description": "Internationalization and Localization for Kashubian",
+    "name": "l10n-csb",
+    "project_path": "localization/l10n-csb",
+    "repo_path": "localization/l10n-csb"
+  },
+  "l10n-cy": {
+    "description": "Internationalization and Localization for Welsh",
+    "name": "l10n-cy",
+    "project_path": "localization/l10n-cy",
+    "repo_path": "localization/l10n-cy"
+  },
+  "l10n-da": {
+    "description": "Internationalization and Localization for Danish",
+    "name": "l10n-da",
+    "project_path": "localization/l10n-da",
+    "repo_path": "localization/l10n-da"
+  },
+  "l10n-de": {
+    "description": "Internationalization and Localization for German",
+    "name": "l10n-de",
+    "project_path": "localization/l10n-de",
+    "repo_path": "localization/l10n-de"
+  },
+  "l10n-el": {
+    "description": "Internationalization and Localization for Greek",
+    "name": "l10n-el",
+    "project_path": "localization/l10n-el",
+    "repo_path": "localization/l10n-el"
+  },
+  "l10n-en": {
+    "description": "Internationalization and Localization for English",
+    "name": "l10n-en",
+    "project_path": "localization/l10n-en",
+    "repo_path": "localization/l10n-en"
+  },
+  "l10n-en_GB": {
+    "description": "Internationalization and Localization for British English",
+    "name": "l10n-en_GB",
+    "project_path": "localization/l10n-en_GB",
+    "repo_path": "localization/l10n-en_GB"
+  },
+  "l10n-eo": {
+    "description": "Internationalization and Localization for Esperanto",
+    "name": "l10n-eo",
+    "project_path": "localization/l10n-eo",
+    "repo_path": "localization/l10n-eo"
+  },
+  "l10n-es": {
+    "description": "Internationalization and Localization for Spanish",
+    "name": "l10n-es",
+    "project_path": "localization/l10n-es",
+    "repo_path": "localization/l10n-es"
+  },
+  "l10n-et": {
+    "description": "Internationalization and Localization for Estonian",
+    "name": "l10n-et",
+    "project_path": "localization/l10n-et",
+    "repo_path": "localization/l10n-et"
+  },
+  "l10n-eu": {
+    "description": "Internationalization and Localization for Basque",
+    "name": "l10n-eu",
+    "project_path": "localization/l10n-eu",
+    "repo_path": "localization/l10n-eu"
+  },
+  "l10n-fa": {
+    "description": "Internationalization and Localization for Persian",
+    "name": "l10n-fa",
+    "project_path": "localization/l10n-fa",
+    "repo_path": "localization/l10n-fa"
+  },
+  "l10n-fi": {
+    "description": "Internationalization and Localization for Finnish",
+    "name": "l10n-fi",
+    "project_path": "localization/l10n-fi",
+    "repo_path": "localization/l10n-fi"
+  },
+  "l10n-fo": {
+    "description": "Internationalization and Localization for Faroese",
+    "name": "l10n-fo",
+    "project_path": "localization/l10n-fo",
+    "repo_path": "localization/l10n-fo"
+  },
+  "l10n-fr": {
+    "description": "Internationalization and Localization for French",
+    "name": "l10n-fr",
+    "project_path": "localization/l10n-fr",
+    "repo_path": "localization/l10n-fr"
+  },
+  "l10n-fy": {
+    "description": "Internationalization and Localization for Frisian",
+    "name": "l10n-fy",
+    "project_path": "localization/l10n-fy",
+    "repo_path": "localization/l10n-fy"
+  },
+  "l10n-ga": {
+    "description": "Internationalization and Localization for Irish",
+    "name": "l10n-ga",
+    "project_path": "localization/l10n-ga",
+    "repo_path": "localization/l10n-ga"
+  },
+  "l10n-gd": {
+    "description": "Internationalization and Localization for Scottish Gaelic",
+    "name": "l10n-gd",
+    "project_path": "localization/l10n-gd",
+    "repo_path": "localization/l10n-gd"
+  },
+  "l10n-gl": {
+    "description": "Internationalization and Localization for Galician",
+    "name": "l10n-gl",
+    "project_path": "localization/l10n-gl",
+    "repo_path": "localization/l10n-gl"
+  },
+  "l10n-gu": {
+    "description": "Internationalization and Localization for Gujarati",
+    "name": "l10n-gu",
+    "project_path": "localization/l10n-gu",
+    "repo_path": "localization/l10n-gu"
+  },
+  "l10n-ha": {
+    "description": "Internationalization and Localization for Hausa",
+    "name": "l10n-ha",
+    "project_path": "localization/l10n-ha",
+    "repo_path": "localization/l10n-ha"
+  },
+  "l10n-he": {
+    "description": "Internationalization and Localization for Hebrew",
+    "name": "l10n-he",
+    "project_path": "localization/l10n-he",
+    "repo_path": "localization/l10n-he"
+  },
+  "l10n-hi": {
+    "description": "Internationalization and Localization for Hindi \u0939\u093f\u0928\u094d\u0926\u0940",
+    "name": "l10n-hi",
+    "project_path": "localization/l10n-hi",
+    "repo_path": "localization/l10n-hi"
+  },
+  "l10n-hne": {
+    "description": "Internationalization and Localization for Chhattisgarhi",
+    "name": "l10n-hne",
+    "project_path": "localization/l10n-hne",
+    "repo_path": "localization/l10n-hne"
+  },
+  "l10n-hr": {
+    "description": "Internationalization and Localization for Croatian Hrvatski",
+    "name": "l10n-hr",
+    "project_path": "localization/l10n-hr",
+    "repo_path": "localization/l10n-hr"
+  },
+  "l10n-hsb": {
+    "description": "Internationalization and Localization for Upper Sorbian",
+    "name": "l10n-hsb",
+    "project_path": "localization/l10n-hsb",
+    "repo_path": "localization/l10n-hsb"
+  },
+  "l10n-hu": {
+    "description": "Internationalization and Localization for Hungarian",
+    "name": "l10n-hu",
+    "project_path": "localization/l10n-hu",
+    "repo_path": "localization/l10n-hu"
+  },
+  "l10n-hy": {
+    "description": "Internationalization and Localization for Armenian",
+    "name": "l10n-hy",
+    "project_path": "localization/l10n-hy",
+    "repo_path": "localization/l10n-hy"
+  },
+  "l10n-ia": {
+    "description": "Internationalization and Localization for Interlingua",
+    "name": "l10n-ia",
+    "project_path": "localization/l10n-ia",
+    "repo_path": "localization/l10n-ia"
+  },
+  "l10n-id": {
+    "description": "Internationalization and Localization for Indonesian",
+    "name": "l10n-id",
+    "project_path": "localization/l10n-id",
+    "repo_path": "localization/l10n-id"
+  },
+  "l10n-ie": {
+    "description": "Internationalization and Localization for Interlingue",
+    "name": "l10n-ie",
+    "project_path": "localization/l10n-ie",
+    "repo_path": "localization/l10n-ie"
+  },
+  "l10n-is": {
+    "description": "Internationalization and Localization for Icelandic",
+    "name": "l10n-is",
+    "project_path": "localization/l10n-is",
+    "repo_path": "localization/l10n-is"
+  },
+  "l10n-it": {
+    "description": "Internationalization and Localization for Italian",
+    "name": "l10n-it",
+    "project_path": "localization/l10n-it",
+    "repo_path": "localization/l10n-it"
+  },
+  "l10n-ja": {
+    "description": "Internationalization and Localization for Japanese",
+    "name": "l10n-ja",
+    "project_path": "localization/l10n-ja",
+    "repo_path": "localization/l10n-ja"
+  },
+  "l10n-ka": {
+    "description": "Internationalization and Localization for Georgian",
+    "name": "l10n-ka",
+    "project_path": "localization/l10n-ka",
+    "repo_path": "localization/l10n-ka"
+  },
+  "l10n-kab": {
+    "description": "Internationalization and Localization for Kabyle",
+    "name": "l10n-kab",
+    "project_path": "localization/l10n-kab",
+    "repo_path": "localization/l10n-kab"
+  },
+  "l10n-kk": {
+    "description": "Internationalization and Localization for Kazakh",
+    "name": "l10n-kk",
+    "project_path": "localization/l10n-kk",
+    "repo_path": "localization/l10n-kk"
+  },
+  "l10n-km": {
+    "description": "Internationalization and Localization for Khmer",
+    "name": "l10n-km",
+    "project_path": "localization/l10n-km",
+    "repo_path": "localization/l10n-km"
+  },
+  "l10n-kn": {
+    "description": "Internationalization and Localization for Kannada",
+    "name": "l10n-kn",
+    "project_path": "localization/l10n-kn",
+    "repo_path": "localization/l10n-kn"
+  },
+  "l10n-ko": {
+    "description": "Internationalization and Localization for Korean \ud55c\uad6d\uc5b4",
+    "name": "l10n-ko",
+    "project_path": "localization/l10n-ko",
+    "repo_path": "localization/l10n-ko"
+  },
+  "l10n-ku": {
+    "description": "Internationalization and Localization for Kurdish",
+    "name": "l10n-ku",
+    "project_path": "localization/l10n-ku",
+    "repo_path": "localization/l10n-ku"
+  },
+  "l10n-ky": {
+    "description": "Internationalization and Localization for Kirghiz",
+    "name": "l10n-ky",
+    "project_path": "localization/l10n-ky",
+    "repo_path": "localization/l10n-ky"
+  },
+  "l10n-lb": {
+    "description": "Internationalization and Localization for Luxembourgish",
+    "name": "l10n-lb",
+    "project_path": "localization/l10n-lb",
+    "repo_path": "localization/l10n-lb"
+  },
+  "l10n-lg": {
+    "description": "Internationalization and Localization for Luganda",
+    "name": "l10n-lg",
+    "project_path": "localization/l10n-lg",
+    "repo_path": "localization/l10n-lg"
+  },
+  "l10n-lo": {
+    "description": "Internationalization and Localization for Lao",
+    "name": "l10n-lo",
+    "project_path": "localization/l10n-lo",
+    "repo_path": "localization/l10n-lo"
+  },
+  "l10n-lt": {
+    "description": "Internationalization and Localization for Lithuanian",
+    "name": "l10n-lt",
+    "project_path": "localization/l10n-lt",
+    "repo_path": "localization/l10n-lt"
+  },
+  "l10n-lv": {
+    "description": "Internationalization and Localization for Latvian",
+    "name": "l10n-lv",
+    "project_path": "localization/l10n-lv",
+    "repo_path": "localization/l10n-lv"
+  },
+  "l10n-mai": {
+    "description": "Internationalization and Localization for Maithili",
+    "name": "l10n-mai",
+    "project_path": "localization/l10n-mai",
+    "repo_path": "localization/l10n-mai"
+  },
+  "l10n-mi": {
+    "description": "Internationalization and Localization for Maori",
+    "name": "l10n-mi",
+    "project_path": "localization/l10n-mi",
+    "repo_path": "localization/l10n-mi"
+  },
+  "l10n-mk": {
+    "description": "Internationalization and Localization for Macedonian",
+    "name": "l10n-mk",
+    "project_path": "localization/l10n-mk",
+    "repo_path": "localization/l10n-mk"
+  },
+  "l10n-ml": {
+    "description": "Internationalization and Localization for Malayalam",
+    "name": "l10n-ml",
+    "project_path": "localization/l10n-ml",
+    "repo_path": "localization/l10n-ml"
+  },
+  "l10n-mn": {
+    "description": "Internationalization and Localization for Mongolian",
+    "name": "l10n-mn",
+    "project_path": "localization/l10n-mn",
+    "repo_path": "localization/l10n-mn"
+  },
+  "l10n-mr": {
+    "description": "Internationalization and Localization for Marathi",
+    "name": "l10n-mr",
+    "project_path": "localization/l10n-mr",
+    "repo_path": "localization/l10n-mr"
+  },
+  "l10n-ms": {
+    "description": "Internationalization and Localization for Malay",
+    "name": "l10n-ms",
+    "project_path": "localization/l10n-ms",
+    "repo_path": "localization/l10n-ms"
+  },
+  "l10n-mt": {
+    "description": "Internationalization and Localization for Maltese",
+    "name": "l10n-mt",
+    "project_path": "localization/l10n-mt",
+    "repo_path": "localization/l10n-mt"
+  },
+  "l10n-my": {
+    "description": "Internationalization and Localization for Burmese",
+    "name": "l10n-my",
+    "project_path": "localization/l10n-my",
+    "repo_path": "localization/l10n-my"
+  },
+  "l10n-nan_TW": {
+    "description": "Internationalization and Localization for Min Nan - Taiwan",
+    "name": "l10n-nan_TW",
+    "project_path": "localization/l10n-nan_TW",
+    "repo_path": "localization/l10n-nan_TW"
+  },
+  "l10n-nan_TW-latin": {
+    "description": "Internationalization and Localization for Min Nan - Taiwan Latin",
+    "name": "l10n-nan_TW-latin",
+    "project_path": "localization/l10n-nan_TW-latin",
+    "repo_path": "localization/l10n-nan_TW-latin"
+  },
+  "l10n-nb": {
+    "description": "Internationalization and Localization for Norwegian Bokm\u00e5l",
+    "name": "l10n-nb",
+    "project_path": "localization/l10n-nb",
+    "repo_path": "localization/l10n-nb"
+  },
+  "l10n-nds": {
+    "description": "Internationalization and Localization for Low Saxon",
+    "name": "l10n-nds",
+    "project_path": "localization/l10n-nds",
+    "repo_path": "localization/l10n-nds"
+  },
+  "l10n-ne": {
+    "description": "Internationalization and Localization for Nepali",
+    "name": "l10n-ne",
+    "project_path": "localization/l10n-ne",
+    "repo_path": "localization/l10n-ne"
+  },
+  "l10n-nl": {
+    "description": "Internationalization and Localization for Dutch",
+    "name": "l10n-nl",
+    "project_path": "localization/l10n-nl",
+    "repo_path": "localization/l10n-nl"
+  },
+  "l10n-nn": {
+    "description": "Internationalization and Localization for Norwegian Nynorsk",
+    "name": "l10n-nn",
+    "project_path": "localization/l10n-nn",
+    "repo_path": "localization/l10n-nn"
+  },
+  "l10n-nso": {
+    "description": "Internationalization and Localization for Northern Sotho",
+    "name": "l10n-nso",
+    "project_path": "localization/l10n-nso",
+    "repo_path": "localization/l10n-nso"
+  },
+  "l10n-oc": {
+    "description": "Internationalization and Localization for Occitan",
+    "name": "l10n-oc",
+    "project_path": "localization/l10n-oc",
+    "repo_path": "localization/l10n-oc"
+  },
+  "l10n-or": {
+    "description": "Internationalization and Localization for Oriya",
+    "name": "l10n-or",
+    "project_path": "localization/l10n-or",
+    "repo_path": "localization/l10n-or"
+  },
+  "l10n-pa": {
+    "description": "Internationalization and Localization for Punjabi",
+    "name": "l10n-pa",
+    "project_path": "localization/l10n-pa",
+    "repo_path": "localization/l10n-pa"
+  },
+  "l10n-pl": {
+    "description": "Internationalization and Localization for Polish",
+    "name": "l10n-pl",
+    "project_path": "localization/l10n-pl",
+    "repo_path": "localization/l10n-pl"
+  },
+  "l10n-ps": {
+    "description": "Internationalization and Localization for Pashto",
+    "name": "l10n-ps",
+    "project_path": "localization/l10n-ps",
+    "repo_path": "localization/l10n-ps"
+  },
+  "l10n-pt": {
+    "description": "Internationalization and Localization for Portuguese",
+    "name": "l10n-pt",
+    "project_path": "localization/l10n-pt",
+    "repo_path": "localization/l10n-pt"
+  },
+  "l10n-pt_BR": {
+    "description": "Internationalization and Localization for Brazilian Portuguese",
+    "name": "l10n-pt_BR",
+    "project_path": "localization/l10n-pt_BR",
+    "repo_path": "localization/l10n-pt_BR"
+  },
+  "l10n-ro": {
+    "description": "Internationalization and Localization for Romanian",
+    "name": "l10n-ro",
+    "project_path": "localization/l10n-ro",
+    "repo_path": "localization/l10n-ro"
+  },
+  "l10n-ru": {
+    "description": "Internationalization and Localization for Russian",
+    "name": "l10n-ru",
+    "project_path": "localization/l10n-ru",
+    "repo_path": "localization/l10n-ru"
+  },
+  "l10n-rw": {
+    "description": "Internationalization and Localization for Kinyarwanda",
+    "name": "l10n-rw",
+    "project_path": "localization/l10n-rw",
+    "repo_path": "localization/l10n-rw"
+  },
+  "l10n-sa": {
+    "description": "Internationalization and Localization for Sanskrit",
+    "name": "l10n-sa",
+    "project_path": "localization/l10n-sa",
+    "repo_path": "localization/l10n-sa"
+  },
+  "l10n-se": {
+    "description": "Internationalization and Localization for Northern Sami",
+    "name": "l10n-se",
+    "project_path": "localization/l10n-se",
+    "repo_path": "localization/l10n-se"
+  },
+  "l10n-si": {
+    "description": "Internationalization and Localization for Sinhala",
+    "name": "l10n-si",
+    "project_path": "localization/l10n-si",
+    "repo_path": "localization/l10n-si"
+  },
+  "l10n-sk": {
+    "description": "Internationalization and Localization for Slovak",
+    "name": "l10n-sk",
+    "project_path": "localization/l10n-sk",
+    "repo_path": "localization/l10n-sk"
+  },
+  "l10n-sl": {
+    "description": "Internationalization and Localization for Slovenian",
+    "name": "l10n-sl",
+    "project_path": "localization/l10n-sl",
+    "repo_path": "localization/l10n-sl"
+  },
+  "l10n-sq": {
+    "description": "Internationalization and Localization for Albanian",
+    "name": "l10n-sq",
+    "project_path": "localization/l10n-sq",
+    "repo_path": "localization/l10n-sq"
+  },
+  "l10n-sr": {
+    "description": "Internationalization and Localization for Serbian",
+    "name": "l10n-sr",
+    "project_path": "localization/l10n-sr",
+    "repo_path": "localization/l10n-sr"
+  },
+  "l10n-sr-ijekavian": {
+    "description": "Internationalization and Localization for Serbian Ijekavian",
+    "name": "l10n-sr-ijekavian",
+    "project_path": "localization/l10n-sr-ijekavian",
+    "repo_path": "localization/l10n-sr-ijekavian"
+  },
+  "l10n-sr-ijekavianlatin": {
+    "description": "Internationalization and Localization for Serbian Ijekavian Latin",
+    "name": "l10n-sr-ijekavianlatin",
+    "project_path": "localization/l10n-sr-ijekavianlatin",
+    "repo_path": "localization/l10n-sr-ijekavianlatin"
+  },
+  "l10n-sr-latin": {
+    "description": "Internationalization and Localization for Serbian Latin",
+    "name": "l10n-sr-latin",
+    "project_path": "localization/l10n-sr-latin",
+    "repo_path": "localization/l10n-sr-latin"
+  },
+  "l10n-ss": {
+    "description": "Internationalization and Localization for Swati",
+    "name": "l10n-ss",
+    "project_path": "localization/l10n-ss",
+    "repo_path": "localization/l10n-ss"
+  },
+  "l10n-summit": {
+    "description": "Utilities and other configuration necessary to run summit based localization for a given language",
+    "name": "l10n-summit",
+    "project_path": "localization/l10n-summit",
+    "repo_path": "localization/l10n-summit"
+  },
+  "l10n-sv": {
+    "description": "Internationalization and Localization for Swedish",
+    "name": "l10n-sv",
+    "project_path": "localization/l10n-sv",
+    "repo_path": "localization/l10n-sv"
+  },
+  "l10n-sw": {
+    "description": "Internationalization and Localization for Swahili",
+    "name": "l10n-sw",
+    "project_path": "localization/l10n-sw",
+    "repo_path": "localization/l10n-sw"
+  },
+  "l10n-ta": {
+    "description": "Internationalization and Localization for Tamil",
+    "name": "l10n-ta",
+    "project_path": "localization/l10n-ta",
+    "repo_path": "localization/l10n-ta"
+  },
+  "l10n-te": {
+    "description": "Internationalization and Localization for Telugu",
+    "name": "l10n-te",
+    "project_path": "localization/l10n-te",
+    "repo_path": "localization/l10n-te"
+  },
   "l10n-templates": {
     "description": "Templates for localization of KDE software",
     "name": "l10n-templates",
     "project_path": "localization/l10n-templates",
     "repo_path": "localization/l10n-templates"
   },
+  "l10n-templates-history": {
+    "description": "Templates for localization of KDE software",
+    "name": "l10n-templates-history",
+    "project_path": "localization/l10n-templates-history",
+    "repo_path": "localization/l10n-templates-history"
+  },
+  "l10n-tg": {
+    "description": "Internationalization and Localization for Tajik",
+    "name": "l10n-tg",
+    "project_path": "localization/l10n-tg",
+    "repo_path": "localization/l10n-tg"
+  },
+  "l10n-th": {
+    "description": "Internationalization and Localization for Thai",
+    "name": "l10n-th",
+    "project_path": "localization/l10n-th",
+    "repo_path": "localization/l10n-th"
+  },
+  "l10n-tn": {
+    "description": "Internationalization and Localization for Tswana",
+    "name": "l10n-tn",
+    "project_path": "localization/l10n-tn",
+    "repo_path": "localization/l10n-tn"
+  },
+  "l10n-tok": {
+    "description": "Internationalization and Localization for Toki Pona",
+    "name": "l10n-tok",
+    "project_path": "localization/l10n-tok",
+    "repo_path": "localization/l10n-tok"
+  },
+  "l10n-tr": {
+    "description": "Internationalization and Localization for Turkish",
+    "name": "l10n-tr",
+    "project_path": "localization/l10n-tr",
+    "repo_path": "localization/l10n-tr"
+  },
+  "l10n-tt": {
+    "description": "Internationalization and Localization for Tatar",
+    "name": "l10n-tt",
+    "project_path": "localization/l10n-tt",
+    "repo_path": "localization/l10n-tt"
+  },
+  "l10n-ug": {
+    "description": "Internationalization and Localization for Uyghur",
+    "name": "l10n-ug",
+    "project_path": "localization/l10n-ug",
+    "repo_path": "localization/l10n-ug"
+  },
+  "l10n-uk": {
+    "description": "Internationalization and Localization for Ukrainian",
+    "name": "l10n-uk",
+    "project_path": "localization/l10n-uk",
+    "repo_path": "localization/l10n-uk"
+  },
   "l10n-umbrella": {
     "description": "Umbrella repository to allow checking out the most current version of all languages",
     "name": "l10n-umbrella",
     "project_path": "localization/l10n-umbrella",
     "repo_path": "localization/l10n-umbrella"
   },
+  "l10n-uz": {
+    "description": "Internationalization and Localization for Uzbek",
+    "name": "l10n-uz",
+    "project_path": "localization/l10n-uz",
+    "repo_path": "localization/l10n-uz"
+  },
+  "l10n-uz-cyrillic": {
+    "description": "Internationalization and Localization for Uzbek Cyrillic",
+    "name": "l10n-uz-cyrillic",
+    "project_path": "localization/l10n-uz-cyrillic",
+    "repo_path": "localization/l10n-uz-cyrillic"
+  },
+  "l10n-ven": {
+    "description": "Internationalization and Localization for Venda",
+    "name": "l10n-ven",
+    "project_path": "localization/l10n-ven",
+    "repo_path": "localization/l10n-ven"
+  },
+  "l10n-vi": {
+    "description": "Internationalization and Localization for Vietnamese",
+    "name": "l10n-vi",
+    "project_path": "localization/l10n-vi",
+    "repo_path": "localization/l10n-vi"
+  },
+  "l10n-wa": {
+    "description": "Internationalization and Localization for Walloon",
+    "name": "l10n-wa",
+    "project_path": "localization/l10n-wa",
+    "repo_path": "localization/l10n-wa"
+  },
+  "l10n-xh": {
+    "description": "Internationalization and Localization for Xhosa",
+    "name": "l10n-xh",
+    "project_path": "localization/l10n-xh",
+    "repo_path": "localization/l10n-xh"
+  },
+  "l10n-zh_CN": {
+    "description": "Internationalization and Localization for Chinese Simplified",
+    "name": "l10n-zh_CN",
+    "project_path": "localization/l10n-zh_CN",
+    "repo_path": "localization/l10n-zh_CN"
+  },
+  "l10n-zh_HK": {
+    "description": "Internationalization and Localization for Chinese Hong Kong",
+    "name": "l10n-zh_HK",
+    "project_path": "localization/l10n-zh_HK",
+    "repo_path": "localization/l10n-zh_HK"
+  },
+  "l10n-zh_TW": {
+    "description": "Internationalization and Localization for Chinese Traditional",
+    "name": "l10n-zh_TW",
+    "project_path": "localization/l10n-zh_TW",
+    "repo_path": "localization/l10n-zh_TW"
+  },
+  "l10n-zu": {
+    "description": "Internationalization and Localization for Zulu",
+    "name": "l10n-zu",
+    "project_path": "localization/l10n-zu",
+    "repo_path": "localization/l10n-zu"
+  },
   "labplot": {
     "description": "LabPlot is a FREE, open source and cross-platform Data Visualization and Analysis software accessible to everyone.",
     "name": "labplot",
@@ -4931,6 +5747,12 @@
     "project_path": "pim/mailimporter",
     "repo_path": "pim/mailimporter"
   },
+  "maki": {
+    "description": "Standing for \"Maki is A KDE Inspector\", Maki is a Quick File Previewer for KDE Plasma.",
+    "name": "maki",
+    "project_path": "system/maki",
+    "repo_path": "system/maki"
+  },
   "mangonel": {
     "description": "Simple and pretty application launcher",
     "name": "mangonel",
@@ -5465,6 +6287,12 @@
     "project_path": "kdegraphics/okular",
     "repo_path": "graphics/okular"
   },
+  "openqa-needler": {
+    "description": "Utility to create and edit needles for openQA test suites.",
+    "name": "openqa-needler",
+    "project_path": "sdk/openqa-needler",
+    "repo_path": "sdk/openqa-needler"
+  },
   "optiimage": {
     "description": "Optimize your images with OptiImage, a useful image compressor that supports PNG, JPEG, WebP and SVG file types.",
     "name": "optiimage",
@@ -5507,6 +6335,12 @@
     "project_path": "frameworks/oxygen-icons",
     "repo_path": "frameworks/oxygen-icons"
   },
+  "oxygen-labs": {
+    "description": "Oxygen-Labs is an umbrella project for experimental Oxygen-related desktop work",
+    "name": "oxygen-labs",
+    "project_path": "libraries/oxygen-labs",
+    "repo_path": "libraries/oxygen-labs"
+  },
   "oxygen-sounds": {
     "description": "The Oxygen Sound Theme",
     "name": "oxygen-sounds",
@@ -5714,8 +6548,8 @@
   "plank-player": {
     "description": "Multimedia Player for playing local files on Plasma Bigscreen allowing navigation with just a remote control",
     "name": "plank-player",
-    "project_path": "workspace/plank-player",
-    "repo_path": "plasma/plank-player"
+    "project_path": "plasma-bigscreen/plank-player",
+    "repo_path": "plasma-bigscreen/plank-player"
   },
   "plasma-active-kickstart": {
     "description": "Repository of Kickstart and Yaml files used to create filesystem images of Plasma Active device adaptations",
@@ -5880,13 +6714,13 @@
     "repo_path": "plasma/plasma-nano"
   },
   "plasma-nm": {
-    "description": "Plasma applet written in QML for managing network connections",
+    "description": "Plasma integration for NetworkManager",
     "name": "plasma-nm",
     "project_path": "workspace/plasma-nm",
     "repo_path": "plasma/plasma-nm"
   },
   "plasma-pa": {
-    "description": "Plasma applet for audio volume management using PulseAudio",
+    "description": "Plasma integration for PulseAudio",
     "name": "plasma-pa",
     "project_path": "workspace/plasma-pa",
     "repo_path": "plasma/plasma-pa"
@@ -6245,6 +7079,12 @@
     "project_path": "libraries/qrtfreader",
     "repo_path": "libraries/qrtfreader"
   },
+  "qt-flatpak-integration": {
+    "description": "Plugins for integrating Qt into a Flatpak environment",
+    "name": "qt-flatpak-integration",
+    "project_path": "libraries/qt-flatpak-integration",
+    "repo_path": "libraries/qt-flatpak-integration"
+  },
   "qt1": {
     "description": "Historical copy of Qt 1, adapted to compile on modern systems (circa. 2016)",
     "name": "qt1",
@@ -6449,6 +7289,12 @@
     "project_path": "workspace/sddm-kcm",
     "repo_path": "plasma/sddm-kcm"
   },
+  "seabass": {
+    "description": "DJ Toolbox",
+    "name": "seabass",
+    "project_path": "multimedia/seabass",
+    "repo_path": "multimedia/seabass"
+  },
   "selenium-webdriver-at-spi": {
     "description": "Selenium/Appium WebDriver implementation based on AT-SPI Accessibility",
     "name": "selenium-webdriver-at-spi",
@@ -7043,6 +7889,12 @@
     "project_path": "sysadmin/neon-tooling",
     "repo_path": "sysadmin/neon-tooling"
   },
+  "sysadmin-oss-fuzz-watcher": {
+    "description": "Repository to perform monitoring of KDE projects on oss-fuzz",
+    "name": "sysadmin-oss-fuzz-watcher",
+    "project_path": "sysadmin/oss-fuzz-watcher",
+    "repo_path": "sysadmin/oss-fuzz-watcher"
+  },
   "sysadmin-projects-api": {
     "description": "API for Projects",
     "name": "sysadmin-projects-api",
@@ -7067,6 +7919,12 @@
     "project_path": "sysadmin/release-tools",
     "repo_path": "sysadmin/release-tools"
   },
+  "sysadmin-renovate-bot": {
+    "description": "Runner and KDE specific customisations for renovatebot - keeping dependencies up to date",
+    "name": "sysadmin-renovate-bot",
+    "project_path": "sysadmin/renovate-bot",
+    "repo_path": "sysadmin/renovate-bot"
+  },
   "sysadmin-replicant": {
     "description": "Agent to mirror all repositories, and changes in them, from a Gitlab instance",
     "name": "sysadmin-replicant",
@@ -8663,6 +9521,18 @@
     "project_path": "www/wikitolearn-translation",
     "repo_path": "unmaintained/wikitolearn-translation"
   },
+  "workspace-mcp-server": {
+    "description": "MCP server for the KDE Plasma workspace",
+    "name": "workspace-mcp-server",
+    "project_path": "system/workspace-mcp-server",
+    "repo_path": "system/workspace-mcp-server"
+  },
+  "workspace-recovery-assistant": {
+    "description": "Assistant which helps to diagnose and fix common problems on KDE Plasma desktop",
+    "name": "workspace-recovery-assistant",
+    "project_path": "system/workspace-recovery-assistant",
+    "repo_path": "system/workspace-recovery-assistant"
+  },
   "xbuilder": {
     "description": "SDK allowing creation of packages for Plasma Mobile",
     "name": "xbuilder",
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index 9406cdb70b25..01d8ab627b69 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1262 +1,1257 @@
 {
   "accessibility-inspector": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/accessibility-inspector-26.08.3.tar.xz",
-    "hash": "sha256-YnXrQGuSuzwRAO5+ANumZsO3OlGlNTIZ8zeiHwoUV2o="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/accessibility-inspector-26.12.0.tar.xz",
+    "hash": "sha256-HFyZLC7DOoGFNK7maOivpOYxA1NycxcuhBeVsdy8eyM="
   },
   "akonadi": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-26.08.3.tar.xz",
-    "hash": "sha256-BOn3PxDuL9xPdKkSkq04n0g718S8fl8le3XfOoq7AqM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/akonadi-26.12.0.tar.xz",
+    "hash": "sha256-17atWqBVxz7ZfnkysXuB251Kq7le1zUwPzw3lI4YEtU="
   },
   "akonadi-calendar": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-calendar-26.08.3.tar.xz",
-    "hash": "sha256-xNY5s34PrfUdKrl2Erv6GJn9tIEKJMDJ69nVs17JLQw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/akonadi-calendar-26.12.0.tar.xz",
+    "hash": "sha256-THF/eBroNWtc6jcIX4tdfz9gJoC4LHKOnc1QmC0/7cE="
   },
   "akonadi-calendar-tools": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-calendar-tools-26.08.3.tar.xz",
-    "hash": "sha256-DUDBKYjYYz+VaobCL439KYBnZXY4CVHWSdfp1+viaKg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/akonadi-calendar-tools-26.12.0.tar.xz",
+    "hash": "sha256-gq4gPRrO1XZNDaiwboZbKJjkLqvJbZ+v+hSRALog4wk="
   },
   "akonadi-contacts": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-contacts-26.08.3.tar.xz",
-    "hash": "sha256-3r47Si2N8ApC80Btll4u3sjfNFGYEDSYTyI3Jf0LmWM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/akonadi-contacts-26.12.0.tar.xz",
+    "hash": "sha256-icyNCivPhH98Bm6pxUkv5O0sX3fR5cOHpuO2nBlFSvE="
   },
   "akonadi-import-wizard": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-import-wizard-26.08.3.tar.xz",
-    "hash": "sha256-4bce9d5fKbMX0SndHD4/pFOGcmBQvy1GrgPNUrIBoDw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/akonadi-import-wizard-26.12.0.tar.xz",
+    "hash": "sha256-3RzV0gYCln43jy5eMvCAOghkqJkCKgI7Mx8/Wetbc54="
   },
   "akonadi-mime": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-mime-26.08.3.tar.xz",
-    "hash": "sha256-mD8JhFdL/bMYHwFfA1j6IEpE3wLE06v+A5Dv+IhwDEs="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/akonadi-mime-26.12.0.tar.xz",
+    "hash": "sha256-w+81eO6anNMxj4d+2jFtLf2qIGfIFRfF6nQ6ScHQ10o="
   },
   "akonadi-search": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadi-search-26.08.3.tar.xz",
-    "hash": "sha256-GDE72uWOmjm2XaiICbp4JgBy+vEYzh48ZzlmrNv3QQE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/akonadi-search-26.12.0.tar.xz",
+    "hash": "sha256-fCVgHwJAxbWa9AI/dpL7bk45MXga9jtZYQoGLXirKzU="
   },
   "akonadiconsole": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/akonadiconsole-26.08.3.tar.xz",
-    "hash": "sha256-lDMegC67Tcolg1ROF/5QbKhnS3SGHbW0stcYkA6o/EA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/akonadiconsole-26.12.0.tar.xz",
+    "hash": "sha256-XeD6NvdWW5j5P2xJ9E8eVCUDH3KGCznb+osoBh/gv1A="
   },
   "akregator": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/akregator-26.08.3.tar.xz",
-    "hash": "sha256-RPoZWePcjnLPAtiCScbU7hpq5jBemSHqGSNwA8Kcvc0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/akregator-26.12.0.tar.xz",
+    "hash": "sha256-eZMoC/+2E4HKHix5O+HsQzLVDnai8pf+vlXsJvtK40M="
   },
   "alligator": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/alligator-26.08.3.tar.xz",
-    "hash": "sha256-qL3Saa2WIPMQfA2yuoBG/LDXvw9SUBplg/TmD1i46Vo="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/alligator-26.12.0.tar.xz",
+    "hash": "sha256-Ynv/KrzTHDaukM32X0XrzwusZI032HgCWiwaCGRG28A="
   },
   "analitza": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/analitza-26.08.3.tar.xz",
-    "hash": "sha256-vm2z7bV9oATwJkY19KxGUsdKBa0vJ77ivyj9ynqSJA8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/analitza-26.12.0.tar.xz",
+    "hash": "sha256-BV/fDeEKeZF4wdnuqBC23SgzGmfpVeY9XighLj8hj08="
   },
   "angelfish": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/angelfish-26.08.3.tar.xz",
-    "hash": "sha256-l6k32HEKKhXmO71/UzL8KjaC9jHDWRe0r5/tPWkZ5/Q="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/angelfish-26.12.0.tar.xz",
+    "hash": "sha256-chBGwB7edoOsByJ+Z4IyHediICxp7rkbSD5lsLOhYH0="
   },
   "arianna": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/arianna-26.08.3.tar.xz",
-    "hash": "sha256-kTzQT7+xHFSPEYoX1lDAMW7ddtmJNR8DIKDzv57VOAY="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/arianna-26.12.0.tar.xz",
+    "hash": "sha256-PlOdFrHe3mTwwaGilx9Mfk15nij0E5PZyNaD4dYc0hE="
   },
   "ark": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ark-26.08.3.tar.xz",
-    "hash": "sha256-lwY/T3FM63bOArntgGwxdyFrOjn23dBZgNLbs/jHyno="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ark-26.12.0.tar.xz",
+    "hash": "sha256-Cb9PtuClYkwg3ljBX8v86enVWuXfna7tKJolPOpN1GM="
   },
   "artikulate": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/artikulate-26.08.3.tar.xz",
-    "hash": "sha256-ARgw/wnmceYVw1d/7b9CdVSYXNxSbgC2yS3gR1fQqoI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/artikulate-26.12.0.tar.xz",
+    "hash": "sha256-STvFKQamzeCy7gz+0r95emvQxow3r7A5wlv43LHO0dM="
   },
   "audex": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/audex-26.08.3.tar.xz",
-    "hash": "sha256-W63LYmIbJgm1tXhu3H2whzHONCtP6qn8/LQkTLmzTPM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/audex-26.12.0.tar.xz",
+    "hash": "sha256-gyCI18wv8TZrzh6S7/Oo/tEpJr2PlxbP6ROnnWzK9Lw="
   },
   "audiocd-kio": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/audiocd-kio-26.08.3.tar.xz",
-    "hash": "sha256-vYJW1EgwsKeOsi5S8pX84TExgIzJ8fOkTO1BsLvOopg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/audiocd-kio-26.12.0.tar.xz",
+    "hash": "sha256-nt4MZ7Oxtr0RehGxyShznP5SWCbVb6OVTMni+zb4ceA="
   },
   "audiotube": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/audiotube-26.08.3.tar.xz",
-    "hash": "sha256-awJ8Wv8kv2rg1SeBjX9Y/sVGOdPESCyHKjqkw+QAEgU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/audiotube-26.12.0.tar.xz",
+    "hash": "sha256-iCihv5Dad2zIrRyfvLnLLiINWUbN7mN6J2Uj9h+o8ns="
   },
   "baloo-widgets": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/baloo-widgets-26.08.3.tar.xz",
-    "hash": "sha256-cnTarizPrGT3l1JEPueX2A5VDzO+q+vV7ZO8yYmlb1M="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/baloo-widgets-26.12.0.tar.xz",
+    "hash": "sha256-PzAK/N8oo2V2BEndrcQVUcaILU347Sr+DuZiJGi2Z0g="
   },
   "blinken": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/blinken-26.08.3.tar.xz",
-    "hash": "sha256-3YvHH4w2/5/W1F377E7B+dC6FcPdhjvpQz+mcWn93is="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/blinken-26.12.0.tar.xz",
+    "hash": "sha256-UGbGcpUZkdNM38Ef2lm+9gFJnRgA7fWacGEGtx4/xrE="
   },
   "bomber": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/bomber-26.08.3.tar.xz",
-    "hash": "sha256-JM/VnFxzNfU8qw0Y1iKWdR6+bpIp0yrtJzYDGM2DWCE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/bomber-26.12.0.tar.xz",
+    "hash": "sha256-JuQdmnAd/mi6csrn1H93GJBiTHznHcM3EhUKiRA62sk="
   },
   "bovo": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/bovo-26.08.3.tar.xz",
-    "hash": "sha256-sh/NPTVTNqxx4aqL41B0IeSDIW94O+ZqyzkoxfcrHag="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/bovo-26.12.0.tar.xz",
+    "hash": "sha256-gp+vHOm7oOo2MnidbmAE8ApTL3BhyfqqqCkrhf//ArE="
   },
   "calendarsupport": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/calendarsupport-26.08.3.tar.xz",
-    "hash": "sha256-p9gR8UyEoac2zf59vZwYoUzUpExKjPz3L/hN+7R2cG8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/calendarsupport-26.12.0.tar.xz",
+    "hash": "sha256-vntUNT999elto0TYi1DxiJyKdaf7vt35xG7GpJ5djas="
   },
   "calindori": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/calindori-26.08.3.tar.xz",
-    "hash": "sha256-oFEyNZ/Mkc7lkrtBUh/lGoWdkHqsua29YMbKBJchTKs="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/calindori-26.12.0.tar.xz",
+    "hash": "sha256-qL5d/BEr5oG1kmHAeptBIsUfFCeNfz7F2Oc1BOhzy/s="
   },
   "calligra": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/calligra-26.08.3.tar.xz",
-    "hash": "sha256-QziidyLSO+f5bLDLb7wP1SNRBZfL8oiXtH7PqB6USrQ="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/calligra-26.12.0.tar.xz",
+    "hash": "sha256-cjkMDtY6DFnMg20+r36xqu6WCBLXPVFOPRBRN3f2x8k="
   },
   "cantor": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/cantor-26.08.3.tar.xz",
-    "hash": "sha256-lP7fUjMnu/yc9Y0SjP0FAyAfRJxD95RavW5YMFxoANk="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/cantor-26.12.0.tar.xz",
+    "hash": "sha256-411XPudKPZqAyyJgPPhaJ3KHZZ9Wzi0nTVaz3G35Cfc="
   },
   "colord-kde": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/colord-kde-26.08.3.tar.xz",
-    "hash": "sha256-Pnj/rHndNmnOnwrJLXFmWSf9T6NUPNFcpUVa6gzHWVg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/colord-kde-26.12.0.tar.xz",
+    "hash": "sha256-gkExNf9c9t+/CqT49/6VI8uAsXPHT4+kpL5cakGbOiM="
   },
   "dolphin": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/dolphin-26.08.3.tar.xz",
-    "hash": "sha256-jXOFG6Vh+Buaonu6UxV6WdnuqlSP2C8MnCFntafEpl0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/dolphin-26.12.0.tar.xz",
+    "hash": "sha256-kYNxf3LCqTf+rSpYGbXW9ADDixNF5z+jiaRW0g1YahY="
   },
   "dolphin-plugins": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/dolphin-plugins-26.08.3.tar.xz",
-    "hash": "sha256-MOiBuBr8dcH4MU/afr/TscenzcclRToqcV7XkHSyAoo="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/dolphin-plugins-26.12.0.tar.xz",
+    "hash": "sha256-HroWXXiKcik617EloChyM22oHDly4IspF/KPgaBv8Ss="
   },
   "dragon": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/dragon-26.08.3.tar.xz",
-    "hash": "sha256-tA9BnIrF0Wo2w5ABtHewqI0Z7xq9DCZxtH3GTYRqluM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/dragon-26.12.0.tar.xz",
+    "hash": "sha256-BHVgt4Un152eeOEamcmAzlZHGK14WBIZW9lTJtzRaXs="
   },
   "elisa": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/elisa-26.08.3.tar.xz",
-    "hash": "sha256-HxrQz/zzoRZDufB9bsTx+qAGcEUlKnWlRBFrdOuNWAQ="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/elisa-26.12.0.tar.xz",
+    "hash": "sha256-8QdS1AFYA0tUi/d0s48Wj7PHkZFTwgYkcOP9QgFJAWc="
   },
   "eventviews": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/eventviews-26.08.3.tar.xz",
-    "hash": "sha256-sxitWeT3hPYviaSwrNKfm74MTuAK+0OypaDQwHCXD6c="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/eventviews-26.12.0.tar.xz",
+    "hash": "sha256-5SQfZCGguIuX69Hcd8Cg2W4vRS84vByiairCaRw4h44="
   },
   "falkon": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/falkon-26.08.3.tar.xz",
-    "hash": "sha256-qy3rnH3L/eJ2mrZ1ZTeKJg/6CB31+9Xl99OdUAwlHBE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/falkon-26.12.0.tar.xz",
+    "hash": "sha256-FReC63t6km61AxtxYyW0S/L1d3olr8o6hupleG4Lgog="
   },
   "ffmpegthumbs": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ffmpegthumbs-26.08.3.tar.xz",
-    "hash": "sha256-5VptsMRYJkimkS+y7rvVqMxg5u9QqQ2sA8defmnrY0c="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ffmpegthumbs-26.12.0.tar.xz",
+    "hash": "sha256-el+zruw8c0X2vOV5IdphDRBPTDb27IEBvhH7oeStB0E="
   },
   "filelight": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/filelight-26.08.3.tar.xz",
-    "hash": "sha256-qvb50cyR5As3SY2h3uI4/S3Qt/QwStjqmjVPh2D970Q="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/filelight-26.12.0.tar.xz",
+    "hash": "sha256-tCBXa7fAO/XNoX+XsObPVIbI42tJJKqHKXK3jwtTwL8="
   },
   "francis": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/francis-26.08.3.tar.xz",
-    "hash": "sha256-gzW3cd9tDk5U9b9tClPs/+isrdHSU5KAlW4dsQKl+nU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/francis-26.12.0.tar.xz",
+    "hash": "sha256-6kjwOaX/ofgJtrBiWvlHDd9mUH3644y1kx7zW2J4D8s="
   },
   "ghostwriter": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ghostwriter-26.08.3.tar.xz",
-    "hash": "sha256-y+OUKqd8O+K6ad59hHAlWNN3ZJVnMED5W5nDyzOHJAs="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ghostwriter-26.12.0.tar.xz",
+    "hash": "sha256-X7QbiIdtL3A4grjQHaAIVOyl3fl/8Z7i/7bBWokP3QU="
   },
   "granatier": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/granatier-26.08.3.tar.xz",
-    "hash": "sha256-KH1ouJVFjBd0hSojtkp4aqSerECRrqoqbXxrFUYO9kI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/granatier-26.12.0.tar.xz",
+    "hash": "sha256-lDVGj9VfZ1eRFqzVH1Z9j/L6GhUj6w4IpfMwQKqfriM="
   },
   "grantlee-editor": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/grantlee-editor-26.08.3.tar.xz",
-    "hash": "sha256-9nOXfFQBz93ulZADa2QlTEnpZLvxE2rU3YXnUrgnusM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/grantlee-editor-26.12.0.tar.xz",
+    "hash": "sha256-aEj1QDXiExUbSF5FYwchqVoxt3dhNyoLrdwIr36KSx4="
   },
   "grantleetheme": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/grantleetheme-26.08.3.tar.xz",
-    "hash": "sha256-F9UPgApR+HZx2PIfz00nVAE3L5GKIO3ZDsrTC1Vyuko="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/grantleetheme-26.12.0.tar.xz",
+    "hash": "sha256-CnBCRKi4WcsG8hrHNGfYOfOiz8ja/GGoScY78xAWc/c="
   },
   "gwenview": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/gwenview-26.08.3.tar.xz",
-    "hash": "sha256-FM2QfIKQ5JRQ4uJt2JSFTq7Tp9XcODx0SrfMRyjqK+4="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/gwenview-26.12.0.tar.xz",
+    "hash": "sha256-aCcUYbK6KXvSsjEVn9rICU3P+2oi9T7OYntFbNyC/Sk="
   },
   "incidenceeditor": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/incidenceeditor-26.08.3.tar.xz",
-    "hash": "sha256-kxUXpD5vkIuq/GdQLtY95soz6ecx1axJexAZvkiTzpM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/incidenceeditor-26.12.0.tar.xz",
+    "hash": "sha256-xKs2Rjj8qNI5lD7URpKAAuHL8zqHAiufwpaqfbOeXtQ="
   },
   "isoimagewriter": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/isoimagewriter-26.08.3.tar.xz",
-    "hash": "sha256-do+6QkeAoyFZDJPVmQSFec+koj9cATE7MRFlEuzn1Gw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/isoimagewriter-26.12.0.tar.xz",
+    "hash": "sha256-rw3oCeJooD2BJ/D4RJDKo+yDLDDS+noRlAzBKozz4yk="
   },
   "itinerary": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/itinerary-26.08.3.tar.xz",
-    "hash": "sha256-PnoEsDn5N7OOcfrg66b+V0/ihUZSI2qTPuOMhxlqfMA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/itinerary-26.12.0.tar.xz",
+    "hash": "sha256-Gw183XT2GTtGgK0UhNjxLqkz49EPWtdPZzWriTW1AsI="
   },
   "juk": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/juk-26.08.3.tar.xz",
-    "hash": "sha256-vL061d2WH2352xaZkFqFtmfn+BVoNf6WEbMQQ9lPOdg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/juk-26.12.0.tar.xz",
+    "hash": "sha256-EioNe6acRhN6enyFQHVFIiMQOvKpOCBvl1kXrQ8gqzs="
   },
   "k3b": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/k3b-26.08.3.tar.xz",
-    "hash": "sha256-pybJkiHx2gLqR7vmOigvtRDKmW60SUYdS57N++ae2PU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/k3b-26.12.0.tar.xz",
+    "hash": "sha256-me4/E8wWr0AjgMPcoOkfQD4JYH1LG5JMhZ3AdKk4IRQ="
   },
   "kaccounts-integration": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kaccounts-integration-26.08.3.tar.xz",
-    "hash": "sha256-eyScsCuGemvwsJst3qHndOeDtndwr13nczqiGQ5WpoA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kaccounts-integration-26.12.0.tar.xz",
+    "hash": "sha256-d2ouzgLItoiQQluSZIQCta2yCHxm/vcY3KgTsCuQvQo="
   },
   "kaccounts-providers": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kaccounts-providers-26.08.3.tar.xz",
-    "hash": "sha256-vsZP2fkJiWmxITavRMC5s6mDz7oQpf0loDW46aCcdDs="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kaccounts-providers-26.12.0.tar.xz",
+    "hash": "sha256-uCgKBrX6+znaUs+3WN9/cf8CftB/ioBwHjnHwHKfhU0="
   },
   "kaddressbook": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kaddressbook-26.08.3.tar.xz",
-    "hash": "sha256-ydALitG1//TNUdgrheFpRH9oGx2PUuw07IVzDNyEMis="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kaddressbook-26.12.0.tar.xz",
+    "hash": "sha256-/x6J1U5gL7NrtZ3yuPa3d3GSY4XqBxDMrGGx/r7dXlI="
   },
   "kajongg": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kajongg-26.08.3.tar.xz",
-    "hash": "sha256-UhPazmO0mjaIxcOSrBMAByFQmbK4nSgODaLYHM2B8Ic="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kajongg-26.12.0.tar.xz",
+    "hash": "sha256-jLgDOP4zLQG1DyqiaJBKWz6H5l7T7zuQHVTFNuRkNKQ="
   },
   "kalarm": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kalarm-26.08.3.tar.xz",
-    "hash": "sha256-xNiyMU0mDGfs/93uMFrQ11LqlXSgPOHkOPw4DUODp2Q="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kalarm-26.12.0.tar.xz",
+    "hash": "sha256-/QNjIne904Jq4n+QFmVvTaEcBw/x7uPP/9eVpr9TbWQ="
   },
   "kalgebra": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kalgebra-26.08.3.tar.xz",
-    "hash": "sha256-f4tzrFmOeE3QU6qrQ1jbBWDVwwFI4j8/xoTH6HELw3Y="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kalgebra-26.12.0.tar.xz",
+    "hash": "sha256-hg8TuHUchY/E4i55WOzQNemAwYnmGeJK+wbNSO/OAuA="
   },
   "kalk": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kalk-26.08.3.tar.xz",
-    "hash": "sha256-eUtwbmZdqYnVclkp34BRhwczqqzFi8C/F0qmCgI/npc="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kalk-26.12.0.tar.xz",
+    "hash": "sha256-MR2q7NzkcuP8nH6EC07dZdoz4KLF1STBBSjWZ0NMJS8="
   },
   "kalm": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kalm-26.08.3.tar.xz",
-    "hash": "sha256-DODScogVfm4ao2ya4rBeQnERpyMMxaZHJtXR+K1ZvrA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kalm-26.12.0.tar.xz",
+    "hash": "sha256-h71oqx/X2BpJOv9Yv5nQxMzCVnQI9zSvmp0Z6XWmP3k="
   },
   "kalzium": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kalzium-26.08.3.tar.xz",
-    "hash": "sha256-csJIQqhAwQEn+yMeuBe8r36sRxird/zWj4MEmnozkYs="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kalzium-26.12.0.tar.xz",
+    "hash": "sha256-qwZnITKSdu3vPFP8uLboci0CcDAszOZA11V8jx3FjLU="
   },
   "kamera": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kamera-26.08.3.tar.xz",
-    "hash": "sha256-HqLsrtBE921clDs3ufvYdKCn5398nZgsQJ9arx2tUc0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kamera-26.12.0.tar.xz",
+    "hash": "sha256-vxNgYQ7gLWgViEf/KiOQsDzkYClumqKH9BI3mJm2a/E="
   },
   "kamoso": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kamoso-26.08.3.tar.xz",
-    "hash": "sha256-YkGHSS3Uyh+uF9XkhoGzs607qxvpKgEM0s90s4b45ek="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kamoso-26.12.0.tar.xz",
+    "hash": "sha256-0Yx79nAWqNvrOZ1oGdmVKD5hFLfqDC+1s8LTDdw6RC8="
   },
   "kanagram": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kanagram-26.08.3.tar.xz",
-    "hash": "sha256-VmWoWOtRfwvNKXblHpEAVSxdUHu7vMTQ9jDiGAETOyA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kanagram-26.12.0.tar.xz",
+    "hash": "sha256-GvL73xVp3APd1Ozqc8ErsjUfPf6ezmAb6BGzzOQIWgg="
   },
   "kapman": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kapman-26.08.3.tar.xz",
-    "hash": "sha256-3XpFz5B3mwXyJkgbXEktwyXeMYb7fbikwE19LVCfWPU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kapman-26.12.0.tar.xz",
+    "hash": "sha256-Otot8r9a6KQLy4XsUelJqf3/DYQeSenLpozlR9v3b6I="
   },
   "kapptemplate": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kapptemplate-26.08.3.tar.xz",
-    "hash": "sha256-LLKbE/W4cWs1WQVI0VpleM5vtaw9y8PYYe3hzDOj8gU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kapptemplate-26.12.0.tar.xz",
+    "hash": "sha256-uBn21r3Je6v9FnEzwmZzXN+eIHZpwDYN3ESUDmb5Huk="
   },
   "kasts": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kasts-26.08.3.tar.xz",
-    "hash": "sha256-sMza2qePWiULPKjCV5huYYsSOotqSJ7CUm3KfciEV/s="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kasts-26.12.0.tar.xz",
+    "hash": "sha256-coVhsGpfESa91xqueObjzwk5KjCkJt+vaIIsyvs0PCw="
   },
   "kate": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kate-26.08.3.tar.xz",
-    "hash": "sha256-6Smtndiu67nGJp295SO4Cnru24U4Vesybij8P55tccI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kate-26.12.0.tar.xz",
+    "hash": "sha256-lg92mZI0MQeRe4X3NROsPhcBkoAUUy+qULYIVDbsXgs="
   },
   "katomic": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/katomic-26.08.3.tar.xz",
-    "hash": "sha256-iDg5YVJhIf0aU1SPJT/z6ax1nRioraElkM8RMEbh2LU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/katomic-26.12.0.tar.xz",
+    "hash": "sha256-O8ECzcT5gl40M6+ChF7zahL5O9PjFk8zGRegaT4Q9S0="
   },
   "kbackup": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kbackup-26.08.3.tar.xz",
-    "hash": "sha256-rRlH0UUWPzI6W+Jej7XVmZpJSrEK3ofdyasOVI+9sEE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kbackup-26.12.0.tar.xz",
+    "hash": "sha256-xA+XzDYN9n7WupdnHQqsYsiVvqdpZyYmEOmfb9DVetQ="
   },
   "kblackbox": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kblackbox-26.08.3.tar.xz",
-    "hash": "sha256-GqBf6GxeAGaP1Dkx40BIZ59R2u4nOojkzsFN2ptFUhM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kblackbox-26.12.0.tar.xz",
+    "hash": "sha256-LeZ0CS6h4gEKRJZjL53Qo7ylWMq1qfUqgNw9s2txeQc="
   },
   "kblocks": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kblocks-26.08.3.tar.xz",
-    "hash": "sha256-ygIxiOgu2BNwub/C9k6UQKt/r9k9wLjGTXRKto2M7Ts="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kblocks-26.12.0.tar.xz",
+    "hash": "sha256-N/SyJFF3fkmD9pi1wtwMC4G1NmMumHSJTf1uzY1rNH4="
   },
   "kbounce": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kbounce-26.08.3.tar.xz",
-    "hash": "sha256-wciijHLnQzRbiriOshnT3UpPSAGFophoDbK5sqSvyzw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kbounce-26.12.0.tar.xz",
+    "hash": "sha256-c2VGCxv/5e4Bc3vZJ2XFCf1U38+urYfVfa5YaqgCNL0="
   },
   "kbreakout": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kbreakout-26.08.3.tar.xz",
-    "hash": "sha256-Ex4puzTaHeZJRR2XAt+kCRx1nJ4yC0Y11L4Z6f4H344="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kbreakout-26.12.0.tar.xz",
+    "hash": "sha256-VLr+Pqldew3YlceYxPv03d0x9Qc/G2X0mN4zt2g7rzE="
   },
   "kbruch": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kbruch-26.08.3.tar.xz",
-    "hash": "sha256-MIwKMNGGkG71nurtJ+ThqVp+YnDPPiiJoQxdGpkFIeM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kbruch-26.12.0.tar.xz",
+    "hash": "sha256-umn81xmQuLurnKkysLfj5KAtMX4+uU+V+o4L6PIcajE="
   },
   "kcachegrind": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kcachegrind-26.08.3.tar.xz",
-    "hash": "sha256-5ALjhN/7z5/uWDcW72uaeIvkQhmI/unMjaGxeLmWKjc="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kcachegrind-26.12.0.tar.xz",
+    "hash": "sha256-Ufqe5nHfipLv7bND2807oX2/BgtNCDG/zan+Y+xW4Cg="
   },
   "kcalc": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kcalc-26.08.3.tar.xz",
-    "hash": "sha256-I0gXwhgX1gTaeOIEvQQAJ6fa05C9Z+zTjNgZE19tdzY="
-  },
-  "kcalutils": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kcalutils-26.08.3.tar.xz",
-    "hash": "sha256-qh+IDafA69wkcIypTVkwNIpwnGJB8O0rMeLat7c+gj0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kcalc-26.12.0.tar.xz",
+    "hash": "sha256-MJw/7Ymnp4fSCSdWoQU+Uce123LRc3B81GNJOxs4AQs="
   },
   "kcharselect": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kcharselect-26.08.3.tar.xz",
-    "hash": "sha256-tylcKGlQf1vnm5iENFM6OQ8RCheUOAxjiHYSvL1Qpuk="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kcharselect-26.12.0.tar.xz",
+    "hash": "sha256-6hZDnOscQoYMfk0yg3BbgsLSZgHsXsM5oEAusAYU7n0="
   },
   "kclock": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kclock-26.08.3.tar.xz",
-    "hash": "sha256-w9FuexBbwl+NJ3xobb/ycsdWs2Oo2lDVVeiV+A0YLCs="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kclock-26.12.0.tar.xz",
+    "hash": "sha256-tG/Hep3aaapBCG7NedOn8l2roRCiDXPxJDhKZsIITHg="
   },
   "kcolorchooser": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kcolorchooser-26.08.3.tar.xz",
-    "hash": "sha256-I7W0pqCBy3dWMQWaey6in+1mk1TJcKKNtiVtBrhKapA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kcolorchooser-26.12.0.tar.xz",
+    "hash": "sha256-a/2kaoaVUsYemmfIQNup4x+AEdK0srGMgkx5O/vgnp0="
   },
   "kcron": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kcron-26.08.3.tar.xz",
-    "hash": "sha256-DOepuNzGJQOt3PkYbiE8CZ1F77oSDXqQnftEThxxmug="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kcron-26.12.0.tar.xz",
+    "hash": "sha256-Asro2ZmlyMoZuGIJatRLvk3VJKlYZ2Lr0BGS8dFWgHI="
   },
   "kde-dev-scripts": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kde-dev-scripts-26.08.3.tar.xz",
-    "hash": "sha256-YSVdy1kLeU1uWnM3dxf12ZZG02EQz+ReDBsu2JMxzQk="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kde-dev-scripts-26.12.0.tar.xz",
+    "hash": "sha256-GS8KM9nUcAbRXpkxXhk8mda0U7qk1wtJN3QGt38r2bA="
   },
   "kde-dev-utils": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kde-dev-utils-26.08.3.tar.xz",
-    "hash": "sha256-SeIPeNEdSxY/XLk/6lRbMnO4HH19A7t0vc7XQj0sGqg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kde-dev-utils-26.12.0.tar.xz",
+    "hash": "sha256-cruI48r/6ZTiwCTJe+h8YylEA7rg4IXokVyVn0KUwmA="
   },
   "kde-inotify-survey": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kde-inotify-survey-26.08.3.tar.xz",
-    "hash": "sha256-DDY4K1Hs5OguYHm0GTHuT4FcZN2J/OOw1zDuZOAfQOI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kde-inotify-survey-26.12.0.tar.xz",
+    "hash": "sha256-Qj4K8FcOK19OxS28fC3QY/7XfunZPKWtG4z9YPFldc0="
   },
   "kdebugsettings": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdebugsettings-26.08.3.tar.xz",
-    "hash": "sha256-ycXuiZonZgHiCvhhtC9zdq+Db866wu0VQ5FEqvEuybw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdebugsettings-26.12.0.tar.xz",
+    "hash": "sha256-E1Qy97FSfGilfJwO7bBBKmrmyone+oJ5ZYDphBLs87c="
   },
   "kdeconnect-kde": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdeconnect-kde-26.08.3.tar.xz",
-    "hash": "sha256-9VShkMwVA58SrxSx9MzbN1SjCDJ2I6dQvD9PWbWSOf0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdeconnect-kde-26.12.0.tar.xz",
+    "hash": "sha256-jw7kL/0RiFc1vAu1jvq1bYLwqmpGb9xv1g/tJM0w0kU="
   },
   "kdeedu-data": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdeedu-data-26.08.3.tar.xz",
-    "hash": "sha256-yTdCvhgS8K/Zwm0DTZEOvybmOC3KVM9V2suxn+c4UHU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdeedu-data-26.12.0.tar.xz",
+    "hash": "sha256-93sgD1/RG838Vri6o2nKw4qzR6j725KXWHMfR+94znk="
   },
   "kdegraphics-mobipocket": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdegraphics-mobipocket-26.08.3.tar.xz",
-    "hash": "sha256-6l2XjGYzL9N3+X1oO0w5AhM/IreuxYb8yegQMH8vHzg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdegraphics-mobipocket-26.12.0.tar.xz",
+    "hash": "sha256-hiE39ArD2u8p+zzYMGU3O3DLVapCwxU6W5WuqkrI2vc="
   },
   "kdegraphics-thumbnailers": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdegraphics-thumbnailers-26.08.3.tar.xz",
-    "hash": "sha256-Up6jk9ENjPbWdntznoFrVw3GSQ0AnZWtj/QR0L+TW4A="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdegraphics-thumbnailers-26.12.0.tar.xz",
+    "hash": "sha256-hJD7/BmNMTVzxXepIXOLpohZBhp/IDFYKrgl/juqy1A="
   },
   "kdenetwork-filesharing": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdenetwork-filesharing-26.08.3.tar.xz",
-    "hash": "sha256-u4noB8Qf1tyGnxii6Pls1tOegA63VOjuUSNOBwWSjh0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdenetwork-filesharing-26.12.0.tar.xz",
+    "hash": "sha256-olUAeH10souFA9BIQTZgsf0LeiRr1suvIap3PgB7puY="
   },
   "kdenlive": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdenlive-26.08.3.tar.xz",
-    "hash": "sha256-S/o9yFbsq9Hxsyg3QVkTUOM/0BQfh4vPYzFFDuStyu4="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdenlive-26.12.0.tar.xz",
+    "hash": "sha256-GS+hqZDiQ4+YWJIG3Y1ZsUfCp+YgxHygG7j+6R6/Hpk="
   },
   "kdepim-addons": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdepim-addons-26.08.3.tar.xz",
-    "hash": "sha256-QvoBkyZ8/bV/HbQ+M2X+QsSpC6G7ARnYW+se8NUVKqE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdepim-addons-26.12.0.tar.xz",
+    "hash": "sha256-oFxNIkKhMFGYXGs0kiY/Ua4OTbws3e2bN/A3Z6Sez/A="
   },
   "kdepim-runtime": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdepim-runtime-26.08.3.tar.xz",
-    "hash": "sha256-zNI9ZX4saksJ9I6y1tg4WSsLptvS5l+Zw136eIsvLEA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdepim-runtime-26.12.0.tar.xz",
+    "hash": "sha256-I1ShaGSoEQ0lqnekMM7TdZBAg3u18NMwmElWV3T3tAo="
   },
   "kdesdk-kio": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdesdk-kio-26.08.3.tar.xz",
-    "hash": "sha256-R5O7ozgKuIS1LGy4FQ72GrpKH5UmgNdLmUVCRN9yyIU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdesdk-kio-26.12.0.tar.xz",
+    "hash": "sha256-mNfi2In5L3LGnHC3q+7cDdJ07PGO3ygjknMcuJQPkt8="
   },
   "kdesdk-thumbnailers": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdesdk-thumbnailers-26.08.3.tar.xz",
-    "hash": "sha256-3chTUCllDRNbw24bqtIQMiaNnTA/t3O9Q8ttOj93f9c="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdesdk-thumbnailers-26.12.0.tar.xz",
+    "hash": "sha256-jfUIHxbaAJ4DiWiaUrRwZjsJbqQS3l1i+TR0SIHJKU4="
   },
   "kdev-php": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdev-php-26.08.3.tar.xz",
-    "hash": "sha256-vvz6723rIy/MDIpjFwbvW6k3r7XMVgXBovDdvT1t8hE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdev-php-26.12.0.tar.xz",
+    "hash": "sha256-yZQrkwnYcFXXzZaVpEEgMBmxe3QTf396HqZk+FWvDUU="
   },
   "kdev-python": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdev-python-26.08.3.tar.xz",
-    "hash": "sha256-E8hvMGXZ63y4PnrWhtLmr1hvIwIKVaXdfE4ziuPQZco="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdev-python-26.12.0.tar.xz",
+    "hash": "sha256-HTx/gvKelJOXORERc46ZRwrP1vRJNpnHR7yVcEQ09xE="
   },
   "kdevelop": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdevelop-26.08.3.tar.xz",
-    "hash": "sha256-MJCWcyQfpf18zjHXwo2HR8Lec4dOkEHvxRh2T/wzcmc="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdevelop-26.12.0.tar.xz",
+    "hash": "sha256-hDsTCYuL8j2+q3EIvrsomwP0z3O2PG3lzxORLoqTic8="
   },
   "kdf": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdf-26.08.3.tar.xz",
-    "hash": "sha256-enKip51X1qp1yuWFSNsQpU8L9G6gi13qLJp+38j/fW8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdf-26.12.0.tar.xz",
+    "hash": "sha256-oLPLGK9LiPaXDDyJuie1rLPU6UON2qP46ytsn7OLTBc="
   },
   "kdialog": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdialog-26.08.3.tar.xz",
-    "hash": "sha256-ZMvfMNKfJsBTXWZJSjAyhg5wCSLetEs4OeKrFx5jmmY="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdialog-26.12.0.tar.xz",
+    "hash": "sha256-B86zMQtdHhfKcSxONqJtCoPy1Ia1P1WddJFATO96Nlk="
   },
   "kdiamond": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdiamond-26.08.3.tar.xz",
-    "hash": "sha256-b5cxbXSo2eji2M3JQS2DAOyHrz3YiXLgAboGU6EKX84="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdiamond-26.12.0.tar.xz",
+    "hash": "sha256-jtz8jSKYspVC6jDHqs3bgo4JvJ8HXObXGf3+n4N2iY8="
   },
   "kdominate": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kdominate-26.08.3.tar.xz",
-    "hash": "sha256-JItrtktRvM2DRiRQPaEWM9tpdTtVxyL1VXOSEn9V1Qk="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kdominate-26.12.0.tar.xz",
+    "hash": "sha256-qtfoVZoVqkhOMRkWPFlaFgv6x8P+S7ygHy+vDc8qaSM="
   },
   "keditbookmarks": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/keditbookmarks-26.08.3.tar.xz",
-    "hash": "sha256-IIl9QxV96217qkbKw+qFdXtoXiXZew4gY+GMRmvP30o="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/keditbookmarks-26.12.0.tar.xz",
+    "hash": "sha256-hjuK5p/EBRz3/XTbLmxN9XbrgcwOoVMaPKPEcNtT8WE="
   },
   "keepsecret": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/keepsecret-26.08.3.tar.xz",
-    "hash": "sha256-Sa3dNlOffSg82ZyPqjHQlR0l1oHvFoO4vfVj4ky8pi8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/keepsecret-26.12.0.tar.xz",
+    "hash": "sha256-gzpGE56U9ThWcZImEwKec4hvUOZB9KDjGHS70zGVh9U="
   },
   "keysmith": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/keysmith-26.08.3.tar.xz",
-    "hash": "sha256-6zOepxhdHPt0CqQK3pcS/D0xaT5dw7UqGe2UDJ+YfWE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/keysmith-26.12.0.tar.xz",
+    "hash": "sha256-5nIKuzm/VKv1Sw9eRTDI/CTHnQTDU5E6tYm+Zzo5tfM="
   },
   "kfind": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kfind-26.08.3.tar.xz",
-    "hash": "sha256-TOG+rj+SicaF6yrw4CB6al1LrvANKFC3dCQOKlAeTUI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kfind-26.12.0.tar.xz",
+    "hash": "sha256-WmVUk0QXeuCP+0jTGhN+sULQRP96nXRC0F8Th/ybCBw="
   },
   "kfourinline": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kfourinline-26.08.3.tar.xz",
-    "hash": "sha256-IhlEBGHN60tla+HVTIK3NV2ozG9u49VVS235qaLVGdY="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kfourinline-26.12.0.tar.xz",
+    "hash": "sha256-sBV2Brr9sxCRFLSmz6oppapJk8Ar3jMpUTVcS/6pbl8="
   },
   "kgeography": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kgeography-26.08.3.tar.xz",
-    "hash": "sha256-X6oFee98uQjCAvxzL/ZiUPERq+hDnepTkGOThfjOhfA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kgeography-26.12.0.tar.xz",
+    "hash": "sha256-J7DAbRyTVWakAmqB83Ze/A/ewLoToejaYnnQAsjFfSc="
   },
   "kget": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kget-26.08.3.tar.xz",
-    "hash": "sha256-Y4AyUdiRXeZTxz6xd8ZreGNpz3u8jP6A9PlrzCH5QaM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kget-26.12.0.tar.xz",
+    "hash": "sha256-wN4lyjARlIEoVCcKNa/nAyHWjEyHkFg/pUwJSHC+rn4="
   },
   "kgoldrunner": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kgoldrunner-26.08.3.tar.xz",
-    "hash": "sha256-h9mg+5txr2Ssvl4JxhR815kMHqCw7MkanRYHBDHdmnM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kgoldrunner-26.12.0.tar.xz",
+    "hash": "sha256-bNPYj93Frm+p/VHpVrR1vzL1pZtjP926ZCm+Ag0kOQE="
   },
   "kgpg": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kgpg-26.08.3.tar.xz",
-    "hash": "sha256-frwgdUWurDuHl9LdPdBuKPJeh/pOBBBAcQCGnbzR02E="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kgpg-26.12.0.tar.xz",
+    "hash": "sha256-bPJQ+g8mP/2aT5fBbeU2cKjJWTXhCvcEYeq/a7S0EWo="
   },
   "kgraphviewer": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kgraphviewer-26.08.3.tar.xz",
-    "hash": "sha256-BP6ng+4UYmff6xTETRJemLMCQf93ZJQlXcAmsjRBZOg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kgraphviewer-26.12.0.tar.xz",
+    "hash": "sha256-s4liX6GoCXQUzWCJVTPbmy/cJQ230Gl0brtfH3ckrF4="
   },
   "khangman": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/khangman-26.08.3.tar.xz",
-    "hash": "sha256-JSPpT77S8jES5ggQO41WXzwYWkWyW2kqvMl0MyC1y88="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/khangman-26.12.0.tar.xz",
+    "hash": "sha256-Nso5N+4z58xsu9NFa1oVCrtMCS8ivEqZOuv23Vlwj5Q="
   },
   "khealthcertificate": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/khealthcertificate-26.08.3.tar.xz",
-    "hash": "sha256-HXlcHR/lopQGXn0JPzf749IFnWWXnHrvBL+E6hvmHX0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/khealthcertificate-26.12.0.tar.xz",
+    "hash": "sha256-nDk4HP1XdQ6jUfrDWXZePyfnw7ZrNIkYczG1eCVR5O4="
   },
   "khelpcenter": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/khelpcenter-26.08.3.tar.xz",
-    "hash": "sha256-ijEZ8c6blU4s2YYfqzR9WENBkRyWwxPMY78GmlzMOEw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/khelpcenter-26.12.0.tar.xz",
+    "hash": "sha256-But7fodHICKrqtWvQcn09Yjllq23T5P8hAFVrPb6OaM="
   },
   "kidentitymanagement": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kidentitymanagement-26.08.3.tar.xz",
-    "hash": "sha256-FHLOJXLSEmxc3W8CjrHpdOS7oF7s/OnqQxI2yvFLZKU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kidentitymanagement-26.12.0.tar.xz",
+    "hash": "sha256-Y2qUb49RKhTHQ+hwMWvDbFt6/7hUs9PPsEiYCJI5l7s="
   },
   "kig": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kig-26.08.3.tar.xz",
-    "hash": "sha256-E5y6BGK9Zse/5j7Q4gTeujcTFvR0A1LnoFGQbleEpvc="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kig-26.12.0.tar.xz",
+    "hash": "sha256-ITwYBhCU2Hbzyp1spcPX6vj7ftMuaLVwmAYG1XSZ8nk="
   },
   "kigo": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kigo-26.08.3.tar.xz",
-    "hash": "sha256-i+mdNXeMYpY7dNC02EiBfchgZI1ezN7rN+Y7Dhj/bNw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kigo-26.12.0.tar.xz",
+    "hash": "sha256-odCUjzi5wv+3F/HF/xzmgvUljcIlJKT5nNYqWfigDSY="
   },
   "killbots": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/killbots-26.08.3.tar.xz",
-    "hash": "sha256-2ZygBm9ZUPDSEj2vnt+dfT06elRBBwUS/JZYFM8lpLI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/killbots-26.12.0.tar.xz",
+    "hash": "sha256-kuL5DHhvcEPBDrAjiSZnf6OjyECv0h0HLy5QDPO8gq0="
   },
   "kimagemapeditor": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kimagemapeditor-26.08.3.tar.xz",
-    "hash": "sha256-u/2cz8h0WSXLQxQn+PkkSgSSgO5E/zjrHXFRPrwjWi8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kimagemapeditor-26.12.0.tar.xz",
+    "hash": "sha256-ODb55IO0taLIM6k3me5vHGMKR5EQJd24xuYrEvaiOsw="
   },
   "kimap": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kimap-26.08.3.tar.xz",
-    "hash": "sha256-s8dONlLwss7WuxDDVkct3KSLF3KNI8ElmNGg97wvl2o="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kimap-26.12.0.tar.xz",
+    "hash": "sha256-xvQKCq8QeC6AxyQGj8pCpxmdJlrxxzDlo9bcD0eAjRU="
   },
   "kio-admin": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kio-admin-26.08.3.tar.xz",
-    "hash": "sha256-7alHsqXK0+kOMOpbK1SA/lp1Tw68/FnETLTCGhXCrEM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kio-admin-26.12.0.tar.xz",
+    "hash": "sha256-3YihrbaJsb9VKoGHq0pKBTRJscjdBQVdTmUKKSXVBLw="
   },
   "kio-extras": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kio-extras-26.08.3.tar.xz",
-    "hash": "sha256-X/HhCRsWLNAsImiApq+T5pCKsymTtCD76PwQcY4Wh4A="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kio-extras-26.12.0.tar.xz",
+    "hash": "sha256-A6rxIykhcrGJ0i8lkfpq3tPNl74GR5mNcpCqvtU/KIM="
   },
   "kio-gdrive": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kio-gdrive-26.08.3.tar.xz",
-    "hash": "sha256-yFWMu6zHPRgoM+/oXTuQlge23i30PdDLqqwt6B/arUI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kio-gdrive-26.12.0.tar.xz",
+    "hash": "sha256-SmcyF+r4RcBV+wD9aJ1pjgkq92Mqzan1BnpkZvRyQpA="
   },
   "kio-zeroconf": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kio-zeroconf-26.08.3.tar.xz",
-    "hash": "sha256-/F+zo6nvx51BHUliQW5DSiTbA88Dl2EF+oL9fnvmDps="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kio-zeroconf-26.12.0.tar.xz",
+    "hash": "sha256-qiSYFRFS03hi7ChpZMG6vvgE1TjQP2///usgB1SdcZg="
   },
   "kirigami-gallery": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kirigami-gallery-26.08.3.tar.xz",
-    "hash": "sha256-jEpyEBcDuqquMa5EorvEHRxZyqjVcn22F0/iGMcHROI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kirigami-gallery-26.12.0.tar.xz",
+    "hash": "sha256-j4ryafGxxVuvhOMOHMDEjuqjsKjdCSvkpJdL/l330IY="
   },
   "kiriki": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kiriki-26.08.3.tar.xz",
-    "hash": "sha256-Za+2mKJiSYdmlSriudDC01RPgBdYLn1Y6YfILYTanrA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kiriki-26.12.0.tar.xz",
+    "hash": "sha256-7Rgl6YK9W9jD6Q4sqSH3+sp6eYRSgW27DbIvaYd4sF0="
   },
   "kiten": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kiten-26.08.3.tar.xz",
-    "hash": "sha256-KADuJrzT1G3LmlLzqwdGhw9dk8jdmjeKuSQi3cI08oI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kiten-26.12.0.tar.xz",
+    "hash": "sha256-adeMKGR2UsCpGq3SlatBBZBp/+dreewWdHiLyHY2tf8="
   },
   "kitinerary": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kitinerary-26.08.3.tar.xz",
-    "hash": "sha256-7GNh8K3o9lfp5TSU4MWPuZpHEdv1ZlsUaJSr5WkgEcI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kitinerary-26.12.0.tar.xz",
+    "hash": "sha256-+kxxa8tnhxBdbFQau/7iG2cmBGW2c4U2NukmiZ6KsfY="
   },
   "kjournald": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kjournald-26.08.3.tar.xz",
-    "hash": "sha256-h5YQTAzps7FcJhLSjPXR8UhQLMh/7cs/hK6Cc54jsE8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kjournald-26.12.0.tar.xz",
+    "hash": "sha256-Tjeg3DhLuChoH6IL5Q9GGFxWXnB7Eqx5AIJvkHYQqQQ="
   },
   "kjumpingcube": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kjumpingcube-26.08.3.tar.xz",
-    "hash": "sha256-po9NvUkhdmcnp86/4bABasuQCL+quZBjkr+MLmttTBM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kjumpingcube-26.12.0.tar.xz",
+    "hash": "sha256-uRcMhQ8GRxnoNRnHoG81eq5ehzw9hif2QfoKo5NVh34="
   },
   "kldap": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kldap-26.08.3.tar.xz",
-    "hash": "sha256-o0YOzmGrK7SPbu8kN1MXwi6JczaRK8lbqf7PsNIVl8I="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kldap-26.12.0.tar.xz",
+    "hash": "sha256-yF4oDENqHHsjaa48flWmaMBmNayzAcGTp8pMkEZACuw="
   },
   "kleopatra": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kleopatra-26.08.3.tar.xz",
-    "hash": "sha256-aQDQWPKfs5XqbmN/jWBVcDa9rX49w4ezmoC/6rmsOLQ="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kleopatra-26.12.0.tar.xz",
+    "hash": "sha256-y/7QxLm9uzdRpUSfYe8Wxy9ponGPakJ+PU+mLeh6xAU="
   },
   "klettres": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/klettres-26.08.3.tar.xz",
-    "hash": "sha256-xirReJboxsG0mA29Oah1N7Q73/JhxU+yh84dDHT28Og="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/klettres-26.12.0.tar.xz",
+    "hash": "sha256-2J42jf0CvPzRKn4Rx4JwhkEWjKNH1Rs0SrUblBVdYWQ="
   },
   "klickety": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/klickety-26.08.3.tar.xz",
-    "hash": "sha256-U0dQ8vpBEjeDYtKjWbruzLbg7gIGzZZtMLlhWI4uj6M="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/klickety-26.12.0.tar.xz",
+    "hash": "sha256-pmIbNGlUCL1pfaWI7OU3OyW+xj75d/2PFmeK6zSzd6c="
   },
   "klines": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/klines-26.08.3.tar.xz",
-    "hash": "sha256-kFU7VP7ASlSVnHWyz1eyMuduz1wES84UOMt/zCDPo4o="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/klines-26.12.0.tar.xz",
+    "hash": "sha256-4IE8DCuI+7aNV6mf9VffZT1ZZ+NeX8xwBhVkC0pOuW8="
   },
   "kmag": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kmag-26.08.3.tar.xz",
-    "hash": "sha256-z9W5TVcuj5g4X1wKnPPOY5znIMonCJrRKgaZ2UfSSgg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kmag-26.12.0.tar.xz",
+    "hash": "sha256-J+IVC0SidZX/81nTiYFv7emmGGyMf44TbWyvYQzmnyM="
   },
   "kmahjongg": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kmahjongg-26.08.3.tar.xz",
-    "hash": "sha256-HWr4QD2k9SG/M0NCMX8Ppv5XVRxIUyfCRoG/tymTHJw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kmahjongg-26.12.0.tar.xz",
+    "hash": "sha256-5NDLHP1oS6w2zb8bCdWU6gm9PFhGEpoH7FDFxy0kW44="
   },
   "kmail": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kmail-26.08.3.tar.xz",
-    "hash": "sha256-tn09R6t3KiiRahYzMC4JAc7WXTZjilgGzwxxNLZXBDY="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kmail-26.12.0.tar.xz",
+    "hash": "sha256-fmnM2vo4ZyTekKbiFi3qJHmJ9ru7NGKGnOFqQqhqanY="
   },
   "kmail-account-wizard": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kmail-account-wizard-26.08.3.tar.xz",
-    "hash": "sha256-3UQn9a4qET2sE4vNL/BqHXPnDKV+oPLnI95Q5VZB0F0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kmail-account-wizard-26.12.0.tar.xz",
+    "hash": "sha256-ksvm/CM9Zy/ysShz8PnDvbWwIt0lSjDHVwz15CIGvJ4="
   },
   "kmailtransport": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kmailtransport-26.08.3.tar.xz",
-    "hash": "sha256-bfff7TkMAWugRgyr+bg3Q7eORYoqUQUcxzjtrcXHp84="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kmailtransport-26.12.0.tar.xz",
+    "hash": "sha256-mSLkkdpwJWFw1Iu/Ns/qEnJZP7ERLZk8Rpi/BI216lI="
   },
   "kmbox": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kmbox-26.08.3.tar.xz",
-    "hash": "sha256-uJfiw2CysuDTSrGWzvTJ6ECSDmAB33NTj6BUB8QnC60="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kmbox-26.12.0.tar.xz",
+    "hash": "sha256-Zi0D4rLNS9SkKa2syZkdNsOynHSAxrj8uCAB/sAPfQ4="
   },
   "kmines": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kmines-26.08.3.tar.xz",
-    "hash": "sha256-qn/6ITiuig2GgOLesyiuwVDkPLUlIxsOt4VZ+PGrbag="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kmines-26.12.0.tar.xz",
+    "hash": "sha256-T+bo5aBHscvwhWL7PkAE6iTXZFJi9MjjmwqDkS8v3zM="
   },
   "kmix": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kmix-26.08.3.tar.xz",
-    "hash": "sha256-dS1JwJ7ShKi7hFni3+fZ/ivqaBsXL6enFgnVYBPdb6g="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kmix-26.12.0.tar.xz",
+    "hash": "sha256-uTBYFz2NkJgqJ06LMwO04XRU/aebmmiaf7Xvgm1DhiU="
   },
   "kmousetool": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kmousetool-26.08.3.tar.xz",
-    "hash": "sha256-Extkqf3wRuBFo4si6DPIKYTTxCViDeRE/iyim48Yrvw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kmousetool-26.12.0.tar.xz",
+    "hash": "sha256-SGWHNAkn1fUbvzpQM68oCet6MGFSq2OTEREyjaQ1o+s="
   },
   "kmouth": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kmouth-26.08.3.tar.xz",
-    "hash": "sha256-YbrllMTDVZO2KHP63gCtEdRWynVsx1qBvT9aMj7ckeY="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kmouth-26.12.0.tar.xz",
+    "hash": "sha256-ykBRxo2UPukxJyXvHXEkcOrAKc7Am/5iCZ/HAerTJIw="
   },
   "kmplot": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kmplot-26.08.3.tar.xz",
-    "hash": "sha256-nX8WxP1GTm3WVtMo4RXyXV/Kd7xU3oAt996oyawateI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kmplot-26.12.0.tar.xz",
+    "hash": "sha256-HppMcTRALG9JGOZ9mw7diRyoWnfMj4l2JbftSbUYK8A="
   },
   "knavalbattle": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/knavalbattle-26.08.3.tar.xz",
-    "hash": "sha256-6Pc5Auyjs4rsoVuoto8N8JdTJ2CKRtkW2m8AqqTOn+4="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/knavalbattle-26.12.0.tar.xz",
+    "hash": "sha256-ZY+87h/0ECwM71RSeH2FQswaRfQn9lfN7PY6KE8tdfI="
   },
   "knetwalk": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/knetwalk-26.08.3.tar.xz",
-    "hash": "sha256-NUavDLPi14B81MCi+XEEQfKB14m9IzVff8hgo7oi3Gg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/knetwalk-26.12.0.tar.xz",
+    "hash": "sha256-YlL+mWoGlCWZ+gVzE957uLzsLY1FB9ny5Z9lb3eXYBY="
   },
   "knights": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/knights-26.08.3.tar.xz",
-    "hash": "sha256-7l9Hw0mzQYN573ApR9y0okzrdAR4GbA4tF64fLVyyx8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/knights-26.12.0.tar.xz",
+    "hash": "sha256-qfdqgbJvNCfY4saIPJaxjirpdf7nsetW8ve9zRc0524="
   },
   "koko": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/koko-26.08.3.tar.xz",
-    "hash": "sha256-UakarkDHxgYjXCGO7jL1kEilKDlLpomUp8400mvPPl4="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/koko-26.12.0.tar.xz",
+    "hash": "sha256-yrYiFirtJKd25RrU997h56OntARKxf9wTB817td8mLA="
   },
   "kolf": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kolf-26.08.3.tar.xz",
-    "hash": "sha256-9UZcaAPn3lUZbDCULP5YSoc90rW0jupzXvBFpm0wWyI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kolf-26.12.0.tar.xz",
+    "hash": "sha256-WIns7e2nkxvqvMLQo+g5uGdbDgjINyw1wfTVjAOar8E="
   },
   "kollision": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kollision-26.08.3.tar.xz",
-    "hash": "sha256-p1r+t+9vBmD6Y9MoezuzQAkvTggT3KZ0BlbDQlLIkeY="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kollision-26.12.0.tar.xz",
+    "hash": "sha256-t9SUconGS+kRUr7Ipi7/2iO+jVqok6OU7mB7cq4z5Ko="
   },
   "kolourpaint": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kolourpaint-26.08.3.tar.xz",
-    "hash": "sha256-9VU4DX71KfPDoTDKOcAJT+S+8x6rBSqGBKJVYNgyFCQ="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kolourpaint-26.12.0.tar.xz",
+    "hash": "sha256-vMES1s+7GqgVqhwmPyRe8MLkk4juj/XEU6/q48kIB30="
   },
   "kompare": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kompare-26.08.3.tar.xz",
-    "hash": "sha256-I7QU0tKmmyShi45jqkXRjNlul/jcoCyMk7+2VR+77JY="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kompare-26.12.0.tar.xz",
+    "hash": "sha256-S+yokLyjG6JeRWwXMrxAA9QV+JPRSjlKlkb33RppNf4="
   },
   "kongress": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kongress-26.08.3.tar.xz",
-    "hash": "sha256-oJ6oj7NFHBhTunjoFEEPXBExg7Moz1HeVAHHH9eK3Nw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kongress-26.12.0.tar.xz",
+    "hash": "sha256-82yaekd+ku9vuc7Uk8uL9zEXoLioCiu5cRgxt3XAmFM="
   },
   "konqueror": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/konqueror-26.08.3.tar.xz",
-    "hash": "sha256-3oM3F5HPWCwZzlHNoQiaIcakXDSlZLc88d+cEvpHrJU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/konqueror-26.12.0.tar.xz",
+    "hash": "sha256-A3OYF+ot0j55W6q554P5IFzQNoZnt1Z03Na7e+GW8+k="
   },
   "konquest": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/konquest-26.08.3.tar.xz",
-    "hash": "sha256-0TZZPTFC3iI/+tg9vCDtxwl7vupBEhnQ/6yLTk+eT78="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/konquest-26.12.0.tar.xz",
+    "hash": "sha256-Waojon2hPKKd3IhMkM2jUkATmVgje3hWMhWBehxDj8s="
   },
   "konsole": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/konsole-26.08.3.tar.xz",
-    "hash": "sha256-MYnR0EgwD74GKOqwAbjqEb/W/k+2wLurx8WqBGHa1DA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/konsole-26.12.0.tar.xz",
+    "hash": "sha256-kXE9VlgrKNolRaEkmHkaQOU/+hOHlF4vI6znuZ7D46o="
   },
   "kontact": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kontact-26.08.3.tar.xz",
-    "hash": "sha256-0BMUwM3ip8dfAXi2QMSjKs4PQhpkDarjQPXBdUBupNY="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kontact-26.12.0.tar.xz",
+    "hash": "sha256-7Jqm4diAEt/5ZcJoHH83qh86OIdu8hRFI2R40Smm5pQ="
   },
   "kontactinterface": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kontactinterface-26.08.3.tar.xz",
-    "hash": "sha256-A19tjexrV417D5q39tvuBRY/s5YGs3uxxBAVfwPrL+U="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kontactinterface-26.12.0.tar.xz",
+    "hash": "sha256-LXFtsL+BVvMDUG9ucxR+Cuq6RZg1u8dUpVahCU/TaHY="
   },
   "kontrast": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kontrast-26.08.3.tar.xz",
-    "hash": "sha256-DRvdVukvj00aITUi0tryD/Gmw3GyTEV8F6yxTWdgkQ0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kontrast-26.12.0.tar.xz",
+    "hash": "sha256-pCMiZ+qcPzz7YJlFv/Dju2uwBnSBb5Fdx5l7aXe0jng="
   },
   "konversation": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/konversation-26.08.3.tar.xz",
-    "hash": "sha256-f8fA3FxzcYT9WH5apsraIjTrfwz3W91UJS6n/iWTAoU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/konversation-26.12.0.tar.xz",
+    "hash": "sha256-nZ1LsAzmlVe+UAeQNGtK99JXBQxmNA3ChgdfIYfNXUg="
   },
   "kopeninghours": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kopeninghours-26.08.3.tar.xz",
-    "hash": "sha256-DXhSd+OL834b7V2FdJxI9/wiij+UuZUjb0v1LbRFJBo="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kopeninghours-26.12.0.tar.xz",
+    "hash": "sha256-/1zNfRm1JRMbqluQXPgeY3Ej4pH/LTbhDNKc+ep3kGk="
   },
   "korganizer": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/korganizer-26.08.3.tar.xz",
-    "hash": "sha256-iHbSbWpVKLMsp6rd/YepaSj8e5TPM/Hgesz19scqyqQ="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/korganizer-26.12.0.tar.xz",
+    "hash": "sha256-zKo+T4Xl8HIlIVd9KcBSL5M+qNcsJgAe9Xmmusuz4aI="
   },
   "kosmindoormap": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kosmindoormap-26.08.3.tar.xz",
-    "hash": "sha256-cPhFPO52F3jCzXCh3hiZ55f+mUemFqPGaigG0qThBxE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kosmindoormap-26.12.0.tar.xz",
+    "hash": "sha256-JP1hmiQuFGHPq+VXMqKM505Lqi7+Xthc4Cc0WXGasag="
   },
   "kpat": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kpat-26.08.3.tar.xz",
-    "hash": "sha256-BoHZ8MVdK5wb5u4KMJVPHnP7z2wWUR4ZpgIJXKwJ5FU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kpat-26.12.0.tar.xz",
+    "hash": "sha256-4Zqfoujds1syd3Jb+rpsb0sCX09pF+MYDs6MyJLOJHY="
   },
   "kpimtextedit": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kpimtextedit-26.08.3.tar.xz",
-    "hash": "sha256-D0dPkxBMQu7NsEeU9VObd+qBiiVxkzi8ganNWf4Gn8c="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kpimtextedit-26.12.0.tar.xz",
+    "hash": "sha256-nY+HhFtUxQBtRULn+P2sIvIKjCWOHVWKkBYPRADeouE="
   },
   "kpkpass": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kpkpass-26.08.3.tar.xz",
-    "hash": "sha256-jcV9CDsC1fF3dUf/7iW1XEa4ZpaeXBHt2y6CseDxUdw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kpkpass-26.12.0.tar.xz",
+    "hash": "sha256-JHeF17t2uRVckm7QnCUNnl/CYz6VCKUhk4THGdSB0eg="
   },
   "kpmcore": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kpmcore-26.08.3.tar.xz",
-    "hash": "sha256-3oQweiIz52Gp03rBq0ETY2EzEqWrws40izZq4IHaZEs="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kpmcore-26.12.0.tar.xz",
+    "hash": "sha256-d1RPHrdLlryc4PWW8O88ZnOJZpj2rZG/i594qQxF0RA="
   },
   "kpublictransport": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kpublictransport-26.08.3.tar.xz",
-    "hash": "sha256-YDrZeT62MVGsCNDTL8Ghi8nLSj1cbQXkH8990HPeR6c="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kpublictransport-26.12.0.tar.xz",
+    "hash": "sha256-au19M4TViMbqM4LYujZSaJ8Tel5X1SkyF+gAL9JR11s="
   },
   "kqtquickcharts": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kqtquickcharts-26.08.3.tar.xz",
-    "hash": "sha256-pCrPEMoMMlTKMrFI+PZr+zyNOoxnKIpJp8tbnADim+0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kqtquickcharts-26.12.0.tar.xz",
+    "hash": "sha256-kUS7SeCM5pm/tGi3wtucJvkTZXoybuVKL/smNfH8d7c="
   },
   "krdc": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/krdc-26.08.3.tar.xz",
-    "hash": "sha256-lwCiC8S0Wr6q4HMeR6r3UyEImsj0AR5m5S1+WvzQjkw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/krdc-26.12.0.tar.xz",
+    "hash": "sha256-CMWLX7h3KsU9DHJnJr0Ak5/xrxO4gZ659Mbn5hdealE="
   },
   "krecorder": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/krecorder-26.08.3.tar.xz",
-    "hash": "sha256-bAyM6pQkFiW+9BCAJrV+0WGZ0eWKbDw7jNBgRKbBYfg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/krecorder-26.12.0.tar.xz",
+    "hash": "sha256-MNy5cstHzepLlua5NfrtPiw2rej9cyGnq7zH0yZJTTQ="
   },
   "kreversi": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kreversi-26.08.3.tar.xz",
-    "hash": "sha256-yL4WtJxfxwH4l3/BgM5QyB9RvHxcwmgV3MIV6vGyxTI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kreversi-26.12.0.tar.xz",
+    "hash": "sha256-zZ17TqRG65Lz2Ehkna4rExH6QXuwEYVa6sqEZmYDjpI="
   },
   "krfb": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/krfb-26.08.3.tar.xz",
-    "hash": "sha256-M9VXsnRoTDr4GTp8zZoglvWFPO74mfXuJiCyAw8ygHs="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/krfb-26.12.0.tar.xz",
+    "hash": "sha256-o+1rOG7hZKqnaSTARJjsFSfii8TDSSsL3lYZLMNvfVU="
   },
   "kruler": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kruler-26.08.3.tar.xz",
-    "hash": "sha256-+z8BerfBARPLzCnwmUjBBARoxnAfdl+kb7JFkeDUzms="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kruler-26.12.0.tar.xz",
+    "hash": "sha256-M6v8LN1vKtnbKIdreBsy/ML44kSSua2Wet5qfBol6L4="
   },
   "ksanecore": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ksanecore-26.08.3.tar.xz",
-    "hash": "sha256-Ng+HGT7W3Wcp5nzgkJbfF0P4kuE9tDtuA7AqigNlJN0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ksanecore-26.12.0.tar.xz",
+    "hash": "sha256-f7eYQNCmjh6qZU0CmSC8ImkVgDH364gDjt0t0yPMNvI="
   },
   "kshisen": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kshisen-26.08.3.tar.xz",
-    "hash": "sha256-7BWlRlrd/RuFV1a5C9Umo15dzdYS+DeBhg1z/IyhpmY="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kshisen-26.12.0.tar.xz",
+    "hash": "sha256-f9xWwpY5G/zn/lsq+DmfoB4rrAYaD6wSOF02+4bNE6I="
   },
   "ksirk": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ksirk-26.08.3.tar.xz",
-    "hash": "sha256-ILkHbdcSNADUsZarVOhYtd6uFDCgwCgbVAL2VV/lqeU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ksirk-26.12.0.tar.xz",
+    "hash": "sha256-AdKaWW177b/E31jYeTuVtg33T0w8ba5AJidLFkEoBOQ="
   },
   "ksmtp": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ksmtp-26.08.3.tar.xz",
-    "hash": "sha256-kbDqE1I8MUpijT3Y1NIlmPPsHeDapoznmucySv0m6NU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ksmtp-26.12.0.tar.xz",
+    "hash": "sha256-0oDxvRNfoxr8CowwkbmU4P+LkhaB9yaEEhjL5VYFdX8="
   },
   "ksnakeduel": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ksnakeduel-26.08.3.tar.xz",
-    "hash": "sha256-+4EkigsI0LFgQkKWhUskPuqr+qpklFw2x7R+WHAs/CI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ksnakeduel-26.12.0.tar.xz",
+    "hash": "sha256-fzJyJmhtiSQK48AY/KBQvbl0KPDSa6aGaiwF002ueEg="
   },
   "kspaceduel": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kspaceduel-26.08.3.tar.xz",
-    "hash": "sha256-jME7pMi2LiUs4rmmJrMRK6EtDr1w8p/njzqpWDTJf0E="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kspaceduel-26.12.0.tar.xz",
+    "hash": "sha256-Q+XYXjMiA18ZTWpmuoPt3NrSrbDmE2u4zLWyaBkiKTw="
   },
   "ksquares": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ksquares-26.08.3.tar.xz",
-    "hash": "sha256-iB917a7yMDJu8nWY1/Stu03y/NMhPUEvBt1f7eb+3FM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ksquares-26.12.0.tar.xz",
+    "hash": "sha256-vk2dw07Z618vFz1GCfjeqd6gxPPqkfe7wXWmzDsUlyk="
   },
   "ksudoku": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ksudoku-26.08.3.tar.xz",
-    "hash": "sha256-CasM67rQoV6Vo5+XL6oN3QBLU3b+xv2L5vaj69NYCyA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ksudoku-26.12.0.tar.xz",
+    "hash": "sha256-gOLNc8VCWg+FfrVLXOYh9Bhjr7IsDS2jiL17OyFJ4NY="
   },
   "ksystemlog": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ksystemlog-26.08.3.tar.xz",
-    "hash": "sha256-vK5hbXppqMweCQrvGvBi01MddwvGAzlfX7v7rq4pXto="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ksystemlog-26.12.0.tar.xz",
+    "hash": "sha256-RQ02mvNSIQHfbGGXo7X1YuxrdlyHo0GA6fHbnw1bzSo="
   },
   "kteatime": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kteatime-26.08.3.tar.xz",
-    "hash": "sha256-xJjZf6hhCrcQe/7OV8IXVR6UXAdBDsLHKYCkXBGrFEM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kteatime-26.12.0.tar.xz",
+    "hash": "sha256-Q6C+9frdXlsdo7VgZMktNu8KnnkJW/Ts+DisZ3Ddhzo="
   },
   "ktimer": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ktimer-26.08.3.tar.xz",
-    "hash": "sha256-ZQe6TgwgGD9D3Kz7njKObED7Q2S7K4nbBI/Dl1VMfG8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ktimer-26.12.0.tar.xz",
+    "hash": "sha256-IBYgwaCfwhe+i8cRtixY0l9V85UkIchT2Z57jYbc0Ao="
   },
   "ktnef": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ktnef-26.08.3.tar.xz",
-    "hash": "sha256-utuTOHSECx/CVmKXvkGCsA8eouzwOF2ACoU3980gn6E="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ktnef-26.12.0.tar.xz",
+    "hash": "sha256-wjlnDdPtnIIJVT8QeC7xRAxqUyuRzVVi18DJ+i1X/34="
   },
   "ktorrent": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ktorrent-26.08.3.tar.xz",
-    "hash": "sha256-OfTHMDf+1d2TZCVratfk/wWzAKBI2IqJ8T2TNNWh4gw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ktorrent-26.12.0.tar.xz",
+    "hash": "sha256-z0awbUP5moFdOkRjzU9yJRoarezEkcDbKaO72XbAZZA="
   },
   "ktouch": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ktouch-26.08.3.tar.xz",
-    "hash": "sha256-Eucl6nIvC4VuJ0J3AhtRXnkFKXlxeZHYpkaZAoyIEwc="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ktouch-26.12.0.tar.xz",
+    "hash": "sha256-VqupI7KTXGvHCCZQqZxqljcHs9qOfRFhFSuntpHal8k="
   },
   "ktrip": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ktrip-26.08.3.tar.xz",
-    "hash": "sha256-YgrduytPkka6aCNPyexejsGstNnIl7Q7QLxFGlzfmL8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ktrip-26.12.0.tar.xz",
+    "hash": "sha256-ghqvEYUFiTYol0FdAqU9dOJRL2xBHK1fJGm6ZxFjRDc="
   },
   "ktuberling": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/ktuberling-26.08.3.tar.xz",
-    "hash": "sha256-0Ay74dUPlylkBlK3V/18q39dHhK+QpU9OvOVw3osMxg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/ktuberling-26.12.0.tar.xz",
+    "hash": "sha256-hNFq0zgFtNDvA13b/dZFL2jRXez+8epi0xlTTlzgc3I="
   },
   "kturtle": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kturtle-26.08.3.tar.xz",
-    "hash": "sha256-vm1LiwMqdRv0aKjVxDb1HCE3Bn8l+y89Ls/o1BXbOrw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kturtle-26.12.0.tar.xz",
+    "hash": "sha256-TMPKyGfs2t+mUXD8/g+k34GlNeJnur7oncYJghVDMg0="
   },
   "kubrick": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kubrick-26.08.3.tar.xz",
-    "hash": "sha256-Dl7IMSgTH+npdwHgnot6Ta0f/+8X4fOXA9A5Rz1qDPY="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kubrick-26.12.0.tar.xz",
+    "hash": "sha256-4ZD8PmMDuDzm57cz3sOzYBMBCuImYKV1Yd2qmOiVFVs="
   },
   "kunifiedpush": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kunifiedpush-26.08.3.tar.xz",
-    "hash": "sha256-AVCJmVY5FWiUAcL+TdYIphux96N90JWpG+/Nt5gj5tE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kunifiedpush-26.12.0.tar.xz",
+    "hash": "sha256-2ILhbuXPba2ssInLUDpRfGw7KXWpXFFBuzoDumvflOE="
   },
   "kwalletmanager": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kwalletmanager-26.08.3.tar.xz",
-    "hash": "sha256-qSEKbO7x/ic+rSM//N18qdux0veWJ78dKaU1NBC2dVc="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kwalletmanager-26.12.0.tar.xz",
+    "hash": "sha256-qw2USMUghDEXEIOlLZS+8dgbkm8lyBpc20HngqTk8xE="
   },
   "kwave": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kwave-26.08.3.tar.xz",
-    "hash": "sha256-jsowZosTyDMXIdTpz2GbO7He9cr0YZRCRKv4wl61/Wo="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kwave-26.12.0.tar.xz",
+    "hash": "sha256-RNTzZq8AX4f5LlyEhFejSEoHXMEDtBt7fCUXiFNpr8Y="
   },
   "kweather": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kweather-26.08.3.tar.xz",
-    "hash": "sha256-5gYlrproT7Yho9lesBhtujv4If7Kxa0caRQY+IiLKMo="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kweather-26.12.0.tar.xz",
+    "hash": "sha256-fnyaQgdvQdEExOZM8h+E1o6DRMPmMXx8dPf6wzVhhI8="
   },
   "kweathercore": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kweathercore-26.08.3.tar.xz",
-    "hash": "sha256-miL+4Wuoh7IAxG5a3T5yUOBaod+XdoFFOQ6vZnfn9IU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kweathercore-26.12.0.tar.xz",
+    "hash": "sha256-yTGDwd9GkDgcGu4xtz2CGPI23OLigZuAJpoU8PVUKK0="
   },
   "kwordquiz": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/kwordquiz-26.08.3.tar.xz",
-    "hash": "sha256-Z7FkGz4aEmHfoFVARLjhT+7ZtGPvxYegG8+XBDbApy0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/kwordquiz-26.12.0.tar.xz",
+    "hash": "sha256-83O5cIZOq3Z36FqD7m+RXef7WhlZI5T82+Gny4sibAE="
   },
   "libgravatar": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libgravatar-26.08.3.tar.xz",
-    "hash": "sha256-Jkp+e71mBnx2EzZxQ/8TcFaC1jgYZMhZkWNKn5k/3aw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libgravatar-26.12.0.tar.xz",
+    "hash": "sha256-a+sezjdFriCdwbF4/skbh1RDynEnA50hiJZdgy/f8gQ="
   },
   "libkcddb": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libkcddb-26.08.3.tar.xz",
-    "hash": "sha256-jIt3rH6Qf49mDNat6+QJWzj3OUAYtdAmqyNtUrmrHJ8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libkcddb-26.12.0.tar.xz",
+    "hash": "sha256-ZLBdeCVn7T0Wd29csEwfHbINB3KvMqiDMoyRxJqI4VA="
   },
   "libkdcraw": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libkdcraw-26.08.3.tar.xz",
-    "hash": "sha256-g19DKZ2Xr9N6XgO9SPl3utOIVTxc0Hn6UbG9phUeGRc="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libkdcraw-26.12.0.tar.xz",
+    "hash": "sha256-65/pJVJTIFnppXHZQqyFF51qSOYe1rIwz6Vm1dslOBI="
   },
   "libkdegames": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libkdegames-26.08.3.tar.xz",
-    "hash": "sha256-pUP+ZXYhNmtM2dp8ulahhE9m+MnMn7YW8I8MVRPzPRo="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libkdegames-26.12.0.tar.xz",
+    "hash": "sha256-L+/n/yjELn/gpoBTw6mX1lnonGaOCG6Sigzsbbj3B6Y="
   },
   "libkdepim": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libkdepim-26.08.3.tar.xz",
-    "hash": "sha256-5oY39rUiRULDyo0EL8PrEElpMT7gFIEZufk/oycR83g="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libkdepim-26.12.0.tar.xz",
+    "hash": "sha256-9YTt/f4uU1yV2SOVEGC1Z+dvrlf46x+s/c/7mQ7HdQE="
   },
   "libkeduvocdocument": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libkeduvocdocument-26.08.3.tar.xz",
-    "hash": "sha256-wx0HLOw1rSwy811s4wVjmqZhbgbSZiYxwsC5Eg0bY9k="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libkeduvocdocument-26.12.0.tar.xz",
+    "hash": "sha256-Ku1Y8/vQ6UIQQblXeSzH78CqPmhu2d/RnKWZEtHbRCM="
   },
   "libkexiv2": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libkexiv2-26.08.3.tar.xz",
-    "hash": "sha256-f0qdqnvAUNg1DuTV/rIHEh4xmI3gyYg0eNn73lW+2Sc="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libkexiv2-26.12.0.tar.xz",
+    "hash": "sha256-U4scSPqgWqDC1XdcleOTmZY/f3bkEJOWMCqknvlBS5U="
   },
   "libkgapi": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libkgapi-26.08.3.tar.xz",
-    "hash": "sha256-IEsFsy1Q8mnApjMgHSHWa/auk6cs5XKiTGr9OK7/5cQ="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libkgapi-26.12.0.tar.xz",
+    "hash": "sha256-K040gBej5OL1Z3rC1gT1v6pakX19KquvmZkupvmVuBc="
   },
   "libkleo": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libkleo-26.08.3.tar.xz",
-    "hash": "sha256-zZVnk0CvYL27oBOcA53KS1ozTAMYDbr3ulIOPVFMt6c="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libkleo-26.12.0.tar.xz",
+    "hash": "sha256-TYUMdN/ikamU3qq8vYHW933aNhHkFPg9SyBjGxcg/qI="
   },
   "libkmahjongg": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libkmahjongg-26.08.3.tar.xz",
-    "hash": "sha256-0TxxhN/uZZbCOtTzty1ML9mwZxODp73HwMm2V74tsmc="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libkmahjongg-26.12.0.tar.xz",
+    "hash": "sha256-EJoApQk3zKfL+khtEzFj4gFyqnURsqW4LdSsGkTI+cM="
   },
   "libkomparediff2": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libkomparediff2-26.08.3.tar.xz",
-    "hash": "sha256-h8nmtdz2RGNELzdI5Le3moV0je9IxNZJFSYn4LGDbU8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libkomparediff2-26.12.0.tar.xz",
+    "hash": "sha256-NdnH3zF/FFKUlCn9NDrK1gIvRDd80gt5cccr/39cpxQ="
   },
   "libksane": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libksane-26.08.3.tar.xz",
-    "hash": "sha256-E8U6veaZGQBterc85bMxahyBUDGhoAjnaqwBzepiZHI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libksane-26.12.0.tar.xz",
+    "hash": "sha256-+Qr97l6hZcc4FOjZPGJVySgu7lU/QLf+vEI9PezHn+Y="
   },
   "libksieve": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libksieve-26.08.3.tar.xz",
-    "hash": "sha256-yD8Li5EFfRDdVLgegbCBpb6oYHMNR6QjMkbt1q1z37I="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libksieve-26.12.0.tar.xz",
+    "hash": "sha256-efEdCBXik/4rPHfOd1BT3/wjoQL6h6Rn5Lv+VLz834Q="
   },
   "libktorrent": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/libktorrent-26.08.3.tar.xz",
-    "hash": "sha256-zJo/Qt7apobPAWcwXCjwCaWJblICBzBaXRlX1c4d6is="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/libktorrent-26.12.0.tar.xz",
+    "hash": "sha256-qKioLVkJjM069v2KPEFOSZ29mP+/gTyEEreqsft0+Yg="
   },
   "lokalize": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/lokalize-26.08.3.tar.xz",
-    "hash": "sha256-H9z1Fs5LZk+qKdG2dr2+6Lf9Rd8VanM9QMEHHBAiiis="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/lokalize-26.12.0.tar.xz",
+    "hash": "sha256-8qDqAJwvEyCeLLkYboquLJj1bpuGCwQLEDEBNysduJ0="
   },
   "lskat": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/lskat-26.08.3.tar.xz",
-    "hash": "sha256-xVmsq34YmKmJVNiyjOaQVHBRVXgoyXKvrQ1JDnE/MTQ="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/lskat-26.12.0.tar.xz",
+    "hash": "sha256-DYW3hRtXJsnQ26lNZOUVSWqk+mTX3epcU7xKW+EJdoY="
   },
   "mailcommon": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/mailcommon-26.08.3.tar.xz",
-    "hash": "sha256-L412+DGPMgZeN1yHBEzfAHVjhGyaJOeNuE5vuwE7NTE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/mailcommon-26.12.0.tar.xz",
+    "hash": "sha256-SmJA9V1Bu8nGkxOqYQhaS7FsB7vzup5WG2K3emAO4ak="
   },
   "mailimporter": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/mailimporter-26.08.3.tar.xz",
-    "hash": "sha256-/Z3+5OFaki8oRXWmi9+y5FYT8ge9rtoHkH11YpNtfzI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/mailimporter-26.12.0.tar.xz",
+    "hash": "sha256-spVQT9jUme4RF1Mcb9kon33xyQgXQkX+CC89zf0xv20="
   },
   "marble": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/marble-26.08.3.tar.xz",
-    "hash": "sha256-t6G1LF8eQpqgcjDVR8hj4VDUxIZyz1qS+bfuqsVxgso="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/marble-26.12.0.tar.xz",
+    "hash": "sha256-C/G2KJRC4IO0S2sb9CVkHQiRZTFT9lgknuZR9JQLtGY="
   },
   "markdownpart": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/markdownpart-26.08.3.tar.xz",
-    "hash": "sha256-sSXhkcRNJ+CLsZRH7VCLeJFoiFELhfKD2X+Ud6Xz8ec="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/markdownpart-26.12.0.tar.xz",
+    "hash": "sha256-lH/2n5kMjlqGc7hX77uFmp7F3imCTHt/QIkqhJonRMA="
   },
   "massif-visualizer": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/massif-visualizer-26.08.3.tar.xz",
-    "hash": "sha256-Ac4JTQyMABR6F/gVbbeMD1wxlTthKNTxTQ1CcdA12dU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/massif-visualizer-26.12.0.tar.xz",
+    "hash": "sha256-Uk+Z7B0oiGuvMMrSF/ClWOnxRD6C29vZfJHbTHD5ovw="
   },
   "mbox-importer": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/mbox-importer-26.08.3.tar.xz",
-    "hash": "sha256-rtIoJlB+B9mDr9UmqRChnFtRAkqAjxHfvczwgraTaN4="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/mbox-importer-26.12.0.tar.xz",
+    "hash": "sha256-NC7fxAPRMehpgxczLeV1tMKCc1jvSXQQDfmH4N5j9FA="
   },
   "merkuro": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/merkuro-26.08.3.tar.xz",
-    "hash": "sha256-oy5//zfRbiAKsFFGpiVuWsC/75odzkubQPN3x8MLc6A="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/merkuro-26.12.0.tar.xz",
+    "hash": "sha256-+XDs0yIbcN57+lbL78+yG0mHEQ8KRX3lMiYzENYp0RY="
   },
   "messagelib": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/messagelib-26.08.3.tar.xz",
-    "hash": "sha256-mpxkzNXHIstbbmBdSATqK+UPBoc3dzfLqCVTu+eFbPI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/messagelib-26.12.0.tar.xz",
+    "hash": "sha256-RHFpyGB2KulqQR/WO12uPKrTNIqojht3gmVYLMjZAqE="
   },
   "mimetreeparser": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/mimetreeparser-26.08.3.tar.xz",
-    "hash": "sha256-3Ji2GO5mujilGb5CF5OnUrrhJSrPzp4DiefQZoqfoT0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/mimetreeparser-26.12.0.tar.xz",
+    "hash": "sha256-e1bB/ZTWJhraevORHr4Lgu9Bbw7mN214RBxDFe1QDFQ="
   },
   "minuet": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/minuet-26.08.3.tar.xz",
-    "hash": "sha256-hHOgSxPZxCDnJZZ6MspdyJeUUVGDujW1XhgolZGOdTE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/minuet-26.12.0.tar.xz",
+    "hash": "sha256-KOjd/aughulvUbaXzKu8K4Ejr+ZsL8n3lVNMwUCJ3y4="
   },
   "neochat": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/neochat-26.08.3.tar.xz",
-    "hash": "sha256-CFiJH2QRbsJYgxWLlCM+sPo8dElkA0CGjs+/QgVVXIE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/neochat-26.12.0.tar.xz",
+    "hash": "sha256-YfxNvLkzTcNGKbLMSysXy+9tMh9pTQacbm2FilBa++A="
   },
   "okular": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/okular-26.08.3.tar.xz",
-    "hash": "sha256-jbUnKXtOaqF7MGNzn44aT+IGaRQo/8T/VEBT4REYdBI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/okular-26.12.0.tar.xz",
+    "hash": "sha256-8ILjIjfyQWMf9X4L2kmJJFDepNEvCrMF9b7hn1gkPgw="
   },
   "palapeli": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/palapeli-26.08.3.tar.xz",
-    "hash": "sha256-cdhLH6ovX5HnziDFx6Elrxg58HVwm13WNKuIFUkOnNQ="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/palapeli-26.12.0.tar.xz",
+    "hash": "sha256-ROW5mdiEFxkfpXuC0o3o2JCn+K4K4fBHbTHvKF0UVJ8="
   },
   "parley": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/parley-26.08.3.tar.xz",
-    "hash": "sha256-Z9NTkrlyxO8TKZ3x8RUWlfgMTKqtpu7ECG07IRrfqys="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/parley-26.12.0.tar.xz",
+    "hash": "sha256-8K/Ghg1dgRBAM/2nSVEDwmdDRdOvm4TSw14BI37PPy8="
   },
   "partitionmanager": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/partitionmanager-26.08.3.tar.xz",
-    "hash": "sha256-v/BNr6+A3PqzSehKhbr42q6t6G2gXxCEgd8nyfNtw9k="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/partitionmanager-26.12.0.tar.xz",
+    "hash": "sha256-kPKc8JHDizRKY60kmsZ9HDfs1Q1VS84OEp5DwMnewbY="
   },
   "picmi": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/picmi-26.08.3.tar.xz",
-    "hash": "sha256-ytYoM//Iq8XOBCDj32/zY2f4JR2ha55Hva9Xv18rfvI="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/picmi-26.12.0.tar.xz",
+    "hash": "sha256-1dqIq/G6nUD9rcJdVpduczTAC5Q2WiEid4uae+rPcxE="
   },
   "pim-data-exporter": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/pim-data-exporter-26.08.3.tar.xz",
-    "hash": "sha256-vpm5Ad81Ax0P9rB4qmgcu0deqx30gqV0Sye6caGEhbo="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/pim-data-exporter-26.12.0.tar.xz",
+    "hash": "sha256-sVoDwUzOPqdmAE7RPaGxxRX1nMGzYjCvnPoQUFfBZMk="
   },
   "pim-sieve-editor": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/pim-sieve-editor-26.08.3.tar.xz",
-    "hash": "sha256-qix7hNp3B5mATi3ICGOvIBfZL/JDy8zAcExmus1YENg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/pim-sieve-editor-26.12.0.tar.xz",
+    "hash": "sha256-1BVil34XhrFrdKpYIK1aRjduCwnUu1dMNHcEouoU9yE="
   },
   "pimcommon": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/pimcommon-26.08.3.tar.xz",
-    "hash": "sha256-dsdrZ4F3nZdA6znCg+cXl6i78eHDFOB9UAGfz6EG0uw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/pimcommon-26.12.0.tar.xz",
+    "hash": "sha256-bddQ6NAkGhuEabtWt8Gb4z10TLdGMgrK96I6jRtUv1E="
   },
   "plasma-camera": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/plasma-camera-26.08.3.tar.xz",
-    "hash": "sha256-L2fnWzxZc7476qrqTJpeEWWBO8bzUxG7nk/OUbEHmZY="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/plasma-camera-26.12.0.tar.xz",
+    "hash": "sha256-ZreJ5o1Qq9sEnPI7mt3Cv6Zr6gpMsX7A9C6YMyp6apA="
   },
   "plasma-phonebook": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/plasma-phonebook-26.08.3.tar.xz",
-    "hash": "sha256-Ky/o11EpldxQoKo5XEVMvqaHU0VZ9o+TxhtOzvTMHeU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/plasma-phonebook-26.12.0.tar.xz",
+    "hash": "sha256-Kf+jBbLD4HZdXJHA2z0DKSmlZRYvjcDHJ+y5c1NcbrQ="
   },
   "plasma-settings": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/plasma-settings-26.08.3.tar.xz",
-    "hash": "sha256-Fob6TRps1jfpAEgf2B7NRw0trK4Y2VXk7PmcxfEU0pU="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/plasma-settings-26.12.0.tar.xz",
+    "hash": "sha256-rzbekmyvnlrBXCTO6f6QvAKvmCYgsRjbPlSemt7rae0="
   },
   "plasmatube": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/plasmatube-26.08.3.tar.xz",
-    "hash": "sha256-fzb7zMo3j1nDjTouiqIq4BciJpPv4MGcsZ+ZTlAImuk="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/plasmatube-26.12.0.tar.xz",
+    "hash": "sha256-9JLOAuZT21nAov229lNx4J/K2+GQv7+2d/YvNPT8pDc="
   },
   "poxml": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/poxml-26.08.3.tar.xz",
-    "hash": "sha256-8ES35ubweiEqHw9THOs81mMvoqhKbLUrnKeB9nqa01U="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/poxml-26.12.0.tar.xz",
+    "hash": "sha256-hB+NNM/q2EKag7iDDdjgkrZSmjSTxlN1UOOaBjyje9s="
   },
   "qmlkonsole": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/qmlkonsole-26.08.3.tar.xz",
-    "hash": "sha256-j8LDgXotPoKwmrwZsRGjzZAQnYzY/lFhxjeg19HksEM="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/qmlkonsole-26.12.0.tar.xz",
+    "hash": "sha256-pa/VbdTCp2RKiJ8eGRRXGGLq1qYJ4iW/LWzmNmRbu4Y="
   },
   "qrca": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/qrca-26.08.3.tar.xz",
-    "hash": "sha256-poWGeA08pAWFWrn+kUeILB6/nkTW4qnRRQByJlzXD6A="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/qrca-26.12.0.tar.xz",
+    "hash": "sha256-6L4I6VPXYvIYhlIelAwD83eCZguspPT9gHXqPBzV9qM="
   },
   "rocs": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/rocs-26.08.3.tar.xz",
-    "hash": "sha256-FZROOw4y5lSWUZ6JXlXXSXRW5BpG1aCPdQxd+TLh3VE="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/rocs-26.12.0.tar.xz",
+    "hash": "sha256-7zqvY0U371I65zfLYW5D3ZV8nkWMVzRLZ3YRptIXKXA="
   },
   "signon-kwallet-extension": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/signon-kwallet-extension-26.08.3.tar.xz",
-    "hash": "sha256-6ACQCH7dx/gjrFZH4pAojokL1tI3Kq6qJP8Xzs0EgKk="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/signon-kwallet-extension-26.12.0.tar.xz",
+    "hash": "sha256-EkiOrVoyai0SAAn4YDj85k1xubCoi3818PYakBby7sQ="
   },
   "skanlite": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/skanlite-26.08.3.tar.xz",
-    "hash": "sha256-Aha9z1F+1e6eFwy7tdQxIDKUmXlolvTPwHQL9/NQgnA="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/skanlite-26.12.0.tar.xz",
+    "hash": "sha256-u3HrvbvzVqFRFg9tM0UoDgHzPoKSFHhtr+QJG4fP3Io="
   },
   "skanpage": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/skanpage-26.08.3.tar.xz",
-    "hash": "sha256-8sdTNJ+NnkkRTtA3YVuqtUlIpSjKf0ZPcwtwmeGajm8="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/skanpage-26.12.0.tar.xz",
+    "hash": "sha256-MXGsbUIiue75kRvHpnT71aWzSJgLqCn1ur0ACy8gZdE="
   },
   "skladnik": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/skladnik-26.08.3.tar.xz",
-    "hash": "sha256-j5wSojJbFlVYLuOSfKOJZlU9YnzShGEP/qta4CBgkH4="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/skladnik-26.12.0.tar.xz",
+    "hash": "sha256-oAdInhXMGhRhkUAMgepWfycxkLFNKhltHwHFtPnBYS0="
   },
   "step": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/step-26.08.3.tar.xz",
-    "hash": "sha256-nSA1drhhTIQhC+g7Q/jRi6ckp/e4BbHj8Q8ciV8CiEQ="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/step-26.12.0.tar.xz",
+    "hash": "sha256-P9WkMLeCLXdI/TqlR8sGINQDWY59w44OLpACWuK/jgg="
   },
   "svgpart": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/svgpart-26.08.3.tar.xz",
-    "hash": "sha256-Qtmk2YM7lCjmk8B0SThEAG+DsbSObT8sP7QrpVvIsx0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/svgpart-26.12.0.tar.xz",
+    "hash": "sha256-i6azM5aTZMMulLb9elzjBLmuiuziP3LDa12hC2qHcVA="
   },
   "sweeper": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/sweeper-26.08.3.tar.xz",
-    "hash": "sha256-SxXMrhwcOyCukS4DK5zepNeAHV4/1nEKAfrBxJc/zLg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/sweeper-26.12.0.tar.xz",
+    "hash": "sha256-I0W+5Q2JU18jzHk3p5pfL4MsJ4qUgr0VUuJ8R6/t5VA="
   },
   "telly-skout": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/telly-skout-26.08.3.tar.xz",
-    "hash": "sha256-rT+PYf7icOnte5Nhrzu9s2JZxo2I6NUY1nDlunwP/gg="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/telly-skout-26.12.0.tar.xz",
+    "hash": "sha256-U3W/iwzGMRk0L+VjIF46ied0mOcOqA20VFVF2/7FZfw="
   },
   "tokodon": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/tokodon-26.08.3.tar.xz",
-    "hash": "sha256-estSYmnZKuwmUmqhgsGNIIAYjdyERK3bD/8mBv9DxSw="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/tokodon-26.12.0.tar.xz",
+    "hash": "sha256-Q04gdllsbhwRIZEZkppi7BxQYJ1wbQRDZ/GfZ+A0GJs="
   },
   "umbrello": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/umbrello-26.08.3.tar.xz",
-    "hash": "sha256-Y5X+4hEOtN5zyEqtESinxY5ImAZLwD1I84gSoPkL04o="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/umbrello-26.12.0.tar.xz",
+    "hash": "sha256-bzpEsyMdGn/29LSkD79lwdHa+DZFNsYOSwg/xjRWEa4="
   },
   "yakuake": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/yakuake-26.08.3.tar.xz",
-    "hash": "sha256-FuDvA+hISyhBthYlCbOgACyb0s24a5xJc+RrEcGuxE0="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/yakuake-26.12.0.tar.xz",
+    "hash": "sha256-5V/FYkjhwMyG1mpLwZAouzVhKUrKD0vLsNxhkkaI4Vc="
   },
   "zanshin": {
-    "version": "26.08.3",
-    "url": "mirror://kde/stable/release-service/26.08.3/src/zanshin-26.08.3.tar.xz",
-    "hash": "sha256-1Nh1ZOHpcmIgTpWKwQtO4wKmBY4XtNdDtZzDabGqInk="
+    "version": "26.12.0",
+    "url": "mirror://kde/stable/release-service/26.12.0/src/zanshin-26.12.0.tar.xz",
+    "hash": "sha256-ARMkmaaVu2mhWzUuTFSljdVufXNWJZQmQmulkTxc8fk="
   }
 }
\ No newline at end of file
