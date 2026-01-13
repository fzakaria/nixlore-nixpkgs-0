From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] kdePackages: metadata update
Date: Tue, 13 Jan 2026 19:55:37 +0000
Message-ID: <479797.patch.ed54fa6edc55@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797/commits/ed54fa6edc55b694a5dd3d378ddae64de96b075f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/itinerary/default.nix  |   2 -
 pkgs/kde/gear/kcalc/default.nix      |   2 -
 pkgs/kde/gear/qrca/default.nix       |   2 -
 pkgs/kde/generated/dependencies.json | 147 ++++++++++++++++++++++-----
 pkgs/kde/generated/projects.json     |  40 +++++++-
 5 files changed, 157 insertions(+), 36 deletions(-)

diff --git a/pkgs/kde/gear/itinerary/default.nix b/pkgs/kde/gear/itinerary/default.nix
index 63a587ecdee0..0b2292a2ada3 100644
--- a/pkgs/kde/gear/itinerary/default.nix
+++ b/pkgs/kde/gear/itinerary/default.nix
@@ -3,7 +3,6 @@
   pkg-config,
   qtlocation,
   qtpositioning,
-  qcoro,
   shared-mime-info,
   libical,
 }:
@@ -20,7 +19,6 @@ mkKdeDerivation {
   extraBuildInputs = [
     qtlocation
     qtpositioning
-    qcoro
     libical
   ];
   meta.mainProgram = "itinerary";
diff --git a/pkgs/kde/gear/kcalc/default.nix b/pkgs/kde/gear/kcalc/default.nix
index 1f3d749039cc..bf508790f250 100644
--- a/pkgs/kde/gear/kcalc/default.nix
+++ b/pkgs/kde/gear/kcalc/default.nix
@@ -4,7 +4,6 @@
   gmp,
   libmpc,
   mpfr,
-  kdoctools,
 }:
 mkKdeDerivation {
   pname = "kcalc";
@@ -14,7 +13,6 @@ mkKdeDerivation {
     gmp
     libmpc
     mpfr
-    kdoctools
   ];
   meta.mainProgram = "kcalc";
 }
diff --git a/pkgs/kde/gear/qrca/default.nix b/pkgs/kde/gear/qrca/default.nix
index 0c3dcd1b2c39..864e528b4adc 100644
--- a/pkgs/kde/gear/qrca/default.nix
+++ b/pkgs/kde/gear/qrca/default.nix
@@ -2,7 +2,6 @@
   mkKdeDerivation,
   pkg-config,
   qtmultimedia,
-  kirigami-addons,
 }:
 mkKdeDerivation {
   pname = "qrca";
@@ -10,6 +9,5 @@ mkKdeDerivation {
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qtmultimedia
-    kirigami-addons
   ];
 }
diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index 30af08e22ceb..c31908ff17c6 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -311,7 +311,7 @@
       "ki18n",
       "kio",
       "libkcddb",
-      "libkcompactdisc"
+      "solid"
     ],
     "aura-browser": [
       "kcmutils",
@@ -588,6 +588,7 @@
     ],
     "chessament": [
       "extra-cmake-modules",
+      "karchive",
       "kconfig",
       "kcoreaddons",
       "ki18n",
@@ -599,20 +600,6 @@
       "qqc2-desktop-style",
       "qtkeychain"
     ],
-    "codevis": [
-      "extra-cmake-modules",
-      "kcmutils",
-      "kcrash",
-      "kdoctools",
-      "ki18n",
-      "kiconthemes",
-      "knewstuff",
-      "ktexteditor",
-      "ktexttemplate",
-      "ktextwidgets",
-      "kuserfeedback",
-      "plasma-activities"
-    ],
     "colord-kde": [
       "extra-cmake-modules",
       "kcmutils",
@@ -627,6 +614,15 @@
       "extra-cmake-modules",
       "kwayland"
     ],
+    "cxx-kde-frameworks": [
+      "extra-cmake-modules",
+      "kcmutils",
+      "kconfigwidgets",
+      "kcoreaddons",
+      "kcrash",
+      "ki18n",
+      "kiconthemes"
+    ],
     "cxx-rust-cssparser": [
       "extra-cmake-modules"
     ],
@@ -737,6 +733,10 @@
       "kio",
       "kirigami"
     ],
+    "drawy": [
+      "extra-cmake-modules",
+      "kcrash"
+    ],
     "drkonqi": [
       "extra-cmake-modules",
       "kauth",
@@ -878,7 +878,8 @@
       "extra-cmake-modules"
     ],
     "gcompris": [
-      "extra-cmake-modules"
+      "extra-cmake-modules",
+      "kdoctools"
     ],
     "ghostwriter": [
       "extra-cmake-modules",
@@ -1064,6 +1065,7 @@
       "libquotient",
       "plasma-integration",
       "prison",
+      "qcoro",
       "qqc2-breeze-style",
       "qqc2-desktop-style",
       "qtkeychain",
@@ -1154,6 +1156,7 @@
       "kcolorscheme",
       "kiconthemes",
       "kontactinterface",
+      "ktextaddons",
       "kuserfeedback",
       "libkdepim",
       "pimcommon",
@@ -1184,11 +1187,21 @@
       "knotifyconfig",
       "kstatusnotifieritem",
       "ktextaddons",
+      "kuserfeedback",
       "kwidgetsaddons",
       "kxmlgui",
       "purpose",
       "sonnet"
     ],
+    "kaichat-addons": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "ki18n",
+      "kio",
+      "ktextaddons",
+      "kweathercore"
+    ],
     "kaidan": [
       "extra-cmake-modules",
       "kcoreaddons",
@@ -1446,6 +1459,7 @@
       "kconfig",
       "kcoreaddons",
       "kcrash",
+      "kdoctools",
       "ki18n",
       "kiconthemes",
       "kio",
@@ -1548,8 +1562,10 @@
       "kconfigwidgets",
       "kcoreaddons",
       "kcrash",
+      "kdoctools",
       "kguiaddons",
       "ki18n",
+      "kiconthemes",
       "knotifications",
       "kxmlgui",
       "selenium-webdriver-at-spi"
@@ -1742,6 +1758,9 @@
       "solid",
       "syntax-highlighting"
     ],
+    "kde-qdoc-common": [
+      "extra-cmake-modules"
+    ],
     "kdebugsettings": [
       "extra-cmake-modules",
       "kcompletion",
@@ -1853,7 +1872,8 @@
       "ktextwidgets",
       "kwidgetsaddons",
       "kxmlgui",
-      "purpose"
+      "purpose",
+      "selenium-webdriver-at-spi"
     ],
     "kdepim-addons": [
       "akonadi",
@@ -1958,7 +1978,6 @@
       "plasma-desktop",
       "plasma-nano",
       "plasma-workspace",
-      "plasma5support",
       "selenium-webdriver-at-spi",
       "solid",
       "sonnet"
@@ -3226,7 +3245,6 @@
       "kdbusaddons",
       "kdeclarative",
       "kfilemetadata",
-      "kguiaddons",
       "ki18n",
       "kio",
       "kirigami",
@@ -3336,6 +3354,18 @@
       "knotifications",
       "kosmindoormap"
     ],
+    "konlineaccounts": [
+      "extra-cmake-modules",
+      "kcmutils",
+      "kconfig",
+      "kcoreaddons",
+      "kcrash",
+      "kdbusaddons",
+      "ki18n",
+      "kio",
+      "libkgapi",
+      "qcoro"
+    ],
     "konqueror": [
       "extra-cmake-modules",
       "karchive",
@@ -3397,6 +3427,7 @@
       "grantleetheme",
       "kiconthemes",
       "kontactinterface",
+      "ktextaddons",
       "ktexttemplate",
       "libkdepim",
       "pimcommon"
@@ -3500,6 +3531,7 @@
       "kmime",
       "kontactinterface",
       "kparts",
+      "ktextaddons",
       "kuserfeedback",
       "kwidgetsaddons",
       "kwindowsystem",
@@ -3656,8 +3688,7 @@
       "kwallet",
       "kwidgetsaddons",
       "kwindowsystem",
-      "kxmlgui",
-      "plasma-activities"
+      "kxmlgui"
     ],
     "krdp": [
       "extra-cmake-modules",
@@ -4051,8 +4082,10 @@
       "kconfig",
       "kcoreaddons",
       "ki18n",
+      "kiconthemes",
       "kio",
       "kitemviews",
+      "kservice",
       "ktextwidgets",
       "qtkeychain",
       "sonnet",
@@ -4410,6 +4443,13 @@
       "wayland",
       "wayland-protocols"
     ],
+    "kwin-zones": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kwin",
+      "wayland",
+      "wayland-protocols"
+    ],
     "kwindowsystem": [
       "extra-cmake-modules",
       "plasma-wayland-protocols",
@@ -4678,6 +4718,21 @@
       "kirigami-addons",
       "kitemmodels"
     ],
+    "lightdm-kde-greeter": [
+      "extra-cmake-modules",
+      "kauth",
+      "kcmutils",
+      "kconfig",
+      "kconfigwidgets",
+      "kcoreaddons",
+      "kdeclarative",
+      "ki18n",
+      "kiconthemes",
+      "kpackage",
+      "kservice",
+      "libplasma",
+      "networkmanager-qt"
+    ],
     "lokalize": [
       "extra-cmake-modules",
       "kcolorscheme",
@@ -4846,6 +4901,20 @@
       "mailcommon",
       "mailimporter"
     ],
+    "md4qt": [
+      "extra-cmake-modules"
+    ],
+    "melon": [
+      "baloo",
+      "kbookmarks",
+      "kconfig",
+      "ki18n",
+      "kio",
+      "kitemmodels",
+      "kwindowsystem",
+      "kxmlgui",
+      "nongurigaeru"
+    ],
     "merkuro": [
       "akonadi",
       "akonadi-calendar",
@@ -4924,10 +4993,8 @@
       "kcolorscheme",
       "kconfig",
       "kcoreaddons",
-      "kcrash",
       "kdbusaddons",
       "ki18n",
-      "kiconthemes",
       "kio",
       "kirigami",
       "kirigami-addons",
@@ -4951,6 +5018,13 @@
     "networkmanager-qt": [
       "extra-cmake-modules"
     ],
+    "nongurigaeru": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "kdbusaddons",
+      "ki18n"
+    ],
     "notae": [
       "extra-cmake-modules",
       "kconfig",
@@ -4990,9 +5064,7 @@
       "kdegraphics-mobipocket",
       "ki18n",
       "kio",
-      "kitemviews",
       "kparts",
-      "kpty",
       "ktextwidgets",
       "kwidgetsaddons",
       "kxmlgui",
@@ -5143,6 +5215,7 @@
       "kiconthemes",
       "kimap",
       "kmailtransport",
+      "ktextaddons",
       "kuserfeedback",
       "kwindowsystem",
       "kxmlgui",
@@ -5211,6 +5284,7 @@
     ],
     "plasma-activities-stats": [
       "extra-cmake-modules",
+      "kactivitymanagerd",
       "plasma-activities"
     ],
     "plasma-bigscreen": [
@@ -5271,6 +5345,7 @@
       "baloo",
       "breeze",
       "extra-cmake-modules",
+      "kaccounts-integration",
       "kactivitymanagerd",
       "kauth",
       "kcmutils",
@@ -5311,6 +5386,8 @@
       "plasma-activities",
       "plasma-activities-stats",
       "plasma-integration",
+      "plasma-pa",
+      "plasma-sdk",
       "plasma-workspace",
       "powerdevil",
       "qqc2-desktop-style",
@@ -5345,6 +5422,7 @@
       "kconfig",
       "kcoreaddons",
       "kdbusaddons",
+      "kdeclarative",
       "ki18n",
       "kio",
       "knotifications",
@@ -5844,6 +5922,19 @@
     "pulseaudio-qt": [
       "extra-cmake-modules"
     ],
+    "pumoku": [
+      "extra-cmake-modules",
+      "kcolorscheme",
+      "kconfig",
+      "kcoreaddons",
+      "kcrash",
+      "kdbusaddons",
+      "ki18n",
+      "kiconthemes",
+      "kirigami",
+      "kirigami-addons",
+      "qqc2-desktop-style"
+    ],
     "purpose": [
       "extra-cmake-modules",
       "kconfig",
@@ -5896,6 +5987,7 @@
       "ki18n",
       "kio",
       "kirigami",
+      "kirigami-addons",
       "knotifications",
       "kservice",
       "networkmanager-qt",
@@ -6093,7 +6185,6 @@
       "kiconthemes",
       "kio",
       "kitemviews",
-      "kjobwidgets",
       "knewstuff",
       "knotifyconfig",
       "kparts",
@@ -6102,7 +6193,6 @@
       "ktexttemplate",
       "kwallet",
       "kwidgetsaddons",
-      "kwindowsystem",
       "kxmlgui",
       "plasma-activities"
     ],
@@ -6177,6 +6267,7 @@
       "kirigami",
       "knotifications",
       "kpipewire",
+      "kquickimageeditor",
       "kstatusnotifieritem",
       "kwidgetsaddons",
       "kwindowsystem",
@@ -6510,5 +6601,5 @@
       "kwindowsystem"
     ]
   },
-  "version": "0bb9fa37"
+  "version": "eb343e85"
 }
\ No newline at end of file
diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index 0ede96a3babd..ad17c29940ee 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -792,7 +792,7 @@
     "repo_path": "unmaintained/cutepaste"
   },
   "cxx-kde-frameworks": {
-    "description": "Extension Crate for cxx-qt which allows the use of KDE Frameworks in Rust software",
+    "description": "Bridge KDE Frameworks and Rust using cxx-qt",
     "name": "cxx-kde-frameworks",
     "project_path": "libs/cxx-kde-frameworks",
     "repo_path": "libraries/cxx-kde-frameworks"
@@ -947,6 +947,12 @@
     "project_path": "kdemultimedia/dragon",
     "repo_path": "multimedia/dragon"
   },
+  "drawy": {
+    "description": "Your handy, infinite, brainstorming tool!",
+    "name": "drawy",
+    "project_path": "graphics/drawy",
+    "repo_path": "graphics/drawy"
+  },
   "drkonqi": {
     "description": "Crash handler for KDE software",
     "name": "drkonqi",
@@ -1349,6 +1355,12 @@
     "project_path": "utilities/kaichat",
     "repo_path": "utilities/kaichat"
   },
+  "kaichat-addons": {
+    "description": "Addons for KAIChat",
+    "name": "kaichat-addons",
+    "project_path": "utilities/kaichat-addons",
+    "repo_path": "utilities/kaichat-addons"
+  },
   "kaidan": {
     "description": "Modern chat app for every device",
     "name": "kaidan",
@@ -3305,6 +3317,12 @@
     "project_path": "utils/kongress",
     "repo_path": "utilities/kongress"
   },
+  "konlineaccounts": {
+    "description": "KOnlineAccounts is a system service to allow applications to obtain information about system-wide logged in accounts",
+    "name": "konlineaccounts",
+    "project_path": "system/konlineaccounts",
+    "repo_path": "system/konlineaccounts"
+  },
   "konqueror": {
     "description": "Web browser and Swiss Army knife for any kind of file management and previewing",
     "name": "konqueror",
@@ -4811,6 +4829,12 @@
     "project_path": "base/mangonel",
     "repo_path": "utilities/mangonel"
   },
+  "mankalaengine": {
+    "description": "Engine used for creating computerized opponents for Mancala variants",
+    "name": "mankalaengine",
+    "project_path": "games/mankalaengine",
+    "repo_path": "games/mankalaengine"
+  },
   "marble": {
     "description": "Virtual Globe and World Atlas that you can use to learn more about the Earth",
     "name": "marble",
@@ -5010,7 +5034,7 @@
     "repo_path": "pim/mbox-importer"
   },
   "md4qt": {
-    "description": "Header-only C++ library for parsing Markdown.",
+    "description": "C++ library for parsing Markdown.",
     "name": "md4qt",
     "project_path": "libs/md4qt",
     "repo_path": "libraries/md4qt"
@@ -6005,6 +6029,12 @@
     "project_path": "libs/pulseaudio-qt",
     "repo_path": "libraries/pulseaudio-qt"
   },
+  "pumoku": {
+    "description": "PuMoKu is a classic, 9x9 pumoku solving game aimed at Plasma Mobile",
+    "name": "pumoku",
+    "project_path": "games/pumoku",
+    "repo_path": "games/pumoku"
+  },
   "purpose": {
     "description": "Framework for providing abstractions to get the developer's purposes fulfilled.",
     "name": "purpose",
@@ -6689,6 +6719,12 @@
     "project_path": "sysadmin/ci-utilities",
     "repo_path": "sysadmin/ci-utilities"
   },
+  "sysadmin-craft-ci": {
+    "description": "Contains all tooling necessary to run Craft CI jobs on all platforms",
+    "name": "sysadmin-craft-ci",
+    "project_path": "sysadmin/craft-ci",
+    "repo_path": "sysadmin/craft-ci"
+  },
   "sysadmin-dns": {
     "description": "DNS Zone files for Sysadmin managed domains",
     "name": "sysadmin-dns",
