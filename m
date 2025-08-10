From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] kdePackages: update dependencies
Date: Sun, 10 Aug 2025 10:36:52 +0000
Message-ID: <432489.patch.bf16cf283e31@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/bf16cf283e316fb252df1238ef62157758feb22c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kguiaddons/default.nix    |   6 +-
 pkgs/kde/generated/dependencies.json          | 141 ++++++++++++++----
 .../kde/plasma/polkit-kde-agent-1/default.nix |   2 +
 3 files changed, 117 insertions(+), 32 deletions(-)

diff --git a/pkgs/kde/frameworks/kguiaddons/default.nix b/pkgs/kde/frameworks/kguiaddons/default.nix
index 4392d4ad5b44..10087e2f46d6 100644
--- a/pkgs/kde/frameworks/kguiaddons/default.nix
+++ b/pkgs/kde/frameworks/kguiaddons/default.nix
@@ -2,7 +2,6 @@
   mkKdeDerivation,
   qtwayland,
   pkg-config,
-  wayland-protocols,
 }:
 mkKdeDerivation {
   pname = "kguiaddons";
@@ -10,9 +9,6 @@ mkKdeDerivation {
   hasPythonBindings = true;
 
   extraNativeBuildInputs = [ pkg-config ];
-  extraBuildInputs = [
-    qtwayland
-    wayland-protocols
-  ];
+  extraBuildInputs = [ qtwayland ];
   meta.mainProgram = "kde-geo-uri-handler";
 }
diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index a2a8f6c02a6d..58f03bb030f1 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -20,6 +20,7 @@
       "kiconthemes",
       "kitemmodels",
       "kwidgetsaddons",
+      "kwindowsystem",
       "kxmlgui"
     ],
     "akonadi-calendar": [
@@ -154,6 +155,7 @@
       "kguiaddons",
       "ki18n",
       "kirigami",
+      "kirigami-addons",
       "kstatusnotifieritem",
       "kwidgetsaddons",
       "kwindowsystem",
@@ -184,8 +186,6 @@
       "ktexteditor",
       "kwidgetsaddons",
       "kwindowsystem",
-      "phonon",
-      "qca",
       "solid",
       "threadweaver"
     ],
@@ -340,8 +340,7 @@
       "ki18n",
       "knewstuff",
       "kpackage",
-      "ksvg",
-      "kwindowsystem"
+      "ksvg"
     ],
     "baloo": [
       "extra-cmake-modules",
@@ -618,13 +617,13 @@
       "kwidgetsaddons",
       "kwindowsystem"
     ],
-    "croutons": [
-      "extra-cmake-modules"
-    ],
     "crow-translate": [
       "extra-cmake-modules",
       "kwayland"
     ],
+    "cxx-rust-cssparser": [
+      "extra-cmake-modules"
+    ],
     "daykountdown": [
       "extra-cmake-modules",
       "kcoreaddons",
@@ -706,7 +705,6 @@
       "kuserfeedback",
       "kwindowsystem",
       "packagekit-qt",
-      "phonon",
       "selenium-webdriver-at-spi",
       "solid"
     ],
@@ -1130,6 +1128,7 @@
       "kio",
       "kservice",
       "kwidgetsaddons",
+      "kwindowsystem",
       "kxmlgui"
     ],
     "kaddressbook": [
@@ -1157,6 +1156,24 @@
       "kxmlgui",
       "solid"
     ],
+    "kaichat": [
+      "extra-cmake-modules",
+      "kcompletion",
+      "kconfig",
+      "kcoreaddons",
+      "kcrash",
+      "kdbusaddons",
+      "kdoctools",
+      "ki18n",
+      "kiconthemes",
+      "kio",
+      "kitemviews",
+      "kstatusnotifieritem",
+      "ktextaddons",
+      "kwidgetsaddons",
+      "kxmlgui",
+      "purpose"
+    ],
     "kaidan": [
       "extra-cmake-modules",
       "kcoreaddons",
@@ -2378,7 +2395,8 @@
     "kguiaddons": [
       "extra-cmake-modules",
       "plasma-wayland-protocols",
-      "wayland"
+      "wayland",
+      "wayland-protocols"
     ],
     "khangman": [
       "extra-cmake-modules",
@@ -2625,7 +2643,8 @@
     "kio-fuse": [
       "extra-cmake-modules",
       "kcoreaddons",
-      "kio"
+      "kio",
+      "kio-extras"
     ],
     "kio-gdrive": [
       "extra-cmake-modules",
@@ -2705,6 +2724,15 @@
       "kirigami",
       "kirigami-addons"
     ],
+    "kiss": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "ki18n",
+      "kpackage",
+      "libkscreen",
+      "plasma-desktop"
+    ],
     "kitemmodels": [
       "extra-cmake-modules"
     ],
@@ -3063,6 +3091,7 @@
       "kconfig",
       "kcontacts",
       "kcoreaddons",
+      "kcrash",
       "kdiagram",
       "kguiaddons",
       "kholidays",
@@ -3136,6 +3165,14 @@
       "libkdegames",
       "libplasma"
     ],
+    "knighttime": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "kdbusaddons",
+      "kholidays",
+      "ki18n"
+    ],
     "knotifications": [
       "extra-cmake-modules",
       "kconfig"
@@ -3234,6 +3271,20 @@
       "kxmlgui",
       "syntax-highlighting"
     ],
+    "komodo": [
+      "extra-cmake-modules",
+      "kcolorscheme",
+      "kconfig",
+      "kcoreaddons",
+      "kdbusaddons",
+      "kguiaddons",
+      "ki18n",
+      "kiconthemes",
+      "kirigami",
+      "kirigami-addons",
+      "kitemmodels",
+      "qqc2-desktop-style"
+    ],
     "kompare": [
       "extra-cmake-modules",
       "kcodecs",
@@ -3334,6 +3385,11 @@
       "kwindowsystem",
       "kxmlgui"
     ],
+    "kontainer": [
+      "extra-cmake-modules",
+      "ki18n",
+      "kio"
+    ],
     "kontrast": [
       "extra-cmake-modules",
       "futuresql",
@@ -3417,13 +3473,11 @@
       "kholidays",
       "ki18n",
       "kiconthemes",
-      "kidentitymanagement",
       "kitemviews",
       "kjobwidgets",
       "kldap",
       "kmailtransport",
       "kmime",
-      "knewstuff",
       "kontactinterface",
       "kparts",
       "kuserfeedback",
@@ -3633,6 +3687,16 @@
       "kproperty",
       "kwidgetsaddons"
     ],
+    "kretro": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "ki18n",
+      "kiconthemes",
+      "kirigami",
+      "kirigami-addons",
+      "qqc2-desktop-style"
+    ],
     "kreversi": [
       "extra-cmake-modules",
       "kcolorscheme",
@@ -3695,6 +3759,7 @@
       "kcoreaddons",
       "ki18n",
       "kitemmodels",
+      "kwindowsystem",
       "threadweaver"
     ],
     "krusader": [
@@ -3866,6 +3931,9 @@
       "kwallet",
       "kwidgetsaddons"
     ],
+    "kst-plot": [
+      "extra-cmake-modules"
+    ],
     "kstars": [
       "breeze-icons",
       "extra-cmake-modules",
@@ -4244,12 +4312,10 @@
       "extra-cmake-modules"
     ],
     "kwin": [
-      "aurorae",
       "breeze",
       "breeze-icons",
       "extra-cmake-modules",
       "kcmutils",
-      "kcolorscheme",
       "kconfig",
       "kconfigwidgets",
       "kcoreaddons",
@@ -4281,7 +4347,6 @@
       "wayland-protocols"
     ],
     "kwin-x11": [
-      "aurorae",
       "breeze",
       "breeze-icons",
       "extra-cmake-modules",
@@ -4301,6 +4366,7 @@
       "knewstuff",
       "knotifications",
       "kpackage",
+      "kpipewire",
       "kscreenlocker",
       "kservice",
       "ksvg",
@@ -4643,8 +4709,7 @@
       "ki18n",
       "kio",
       "knewstuff",
-      "kparts",
-      "kwallet"
+      "kparts"
     ],
     "mark": [
       "extra-cmake-modules",
@@ -5122,6 +5187,7 @@
       "plasma-activities"
     ],
     "plasma-bigscreen": [
+      "bluez-qt",
       "kauth",
       "kcmutils",
       "kcodecs",
@@ -5130,6 +5196,7 @@
       "kconfigwidgets",
       "kcoreaddons",
       "ki18n",
+      "kiconthemes",
       "kio",
       "kjobwidgets",
       "knotifications",
@@ -5139,6 +5206,7 @@
       "kwayland",
       "kwidgetsaddons",
       "kwindowsystem",
+      "libkscreen",
       "libplasma",
       "plasma-activities",
       "plasma-activities-stats",
@@ -5176,6 +5244,7 @@
       "baloo",
       "breeze",
       "extra-cmake-modules",
+      "kaccounts-integration",
       "kactivitymanagerd",
       "kauth",
       "kcmutils",
@@ -5287,9 +5356,25 @@
     ],
     "plasma-keyboard": [
       "extra-cmake-modules",
+      "kcmutils",
+      "kconfig",
       "kcoreaddons",
       "ki18n"
     ],
+    "plasma-login-manager": [
+      "extra-cmake-modules",
+      "kauth",
+      "kcmutils",
+      "kconfig",
+      "kdbusaddons",
+      "ki18n",
+      "kio",
+      "kpackage",
+      "kwindowsystem",
+      "layer-shell-qt",
+      "libplasma",
+      "plasma-workspace"
+    ],
     "plasma-mobile": [
       "bluedevil",
       "bluez-qt",
@@ -5418,7 +5503,6 @@
       "kcompletion",
       "kconfig",
       "kcoreaddons",
-      "kcrash",
       "kdbusaddons",
       "ki18n",
       "kiconthemes",
@@ -5532,7 +5616,6 @@
       "kbookmarks",
       "kcmutils",
       "kcodecs",
-      "kcolorscheme",
       "kcompletion",
       "kconfig",
       "kconfigwidgets",
@@ -5541,6 +5624,7 @@
       "kdbusaddons",
       "kdeclarative",
       "kded",
+      "kdesu",
       "kfilemetadata",
       "kglobalaccel",
       "kglobalacceld",
@@ -5646,7 +5730,6 @@
       "kcrash",
       "kdbusaddons",
       "ki18n",
-      "knotifications",
       "kwindowsystem",
       "polkit-qt-1"
     ],
@@ -5839,7 +5922,6 @@
       "extra-cmake-modules",
       "kcolorscheme",
       "kconfig",
-      "kconfigwidgets",
       "kcoreaddons",
       "kcrash",
       "kdbusaddons",
@@ -6137,7 +6219,6 @@
     "systemsettings": [
       "extra-cmake-modules",
       "kcmutils",
-      "kcolorscheme",
       "kconfig",
       "kcrash",
       "kdbusaddons",
@@ -6160,7 +6241,6 @@
     ],
     "tellico": [
       "extra-cmake-modules",
-      "kcolorscheme",
       "kconfig",
       "kconfigwidgets",
       "kcrash",
@@ -6169,12 +6249,12 @@
       "ki18n",
       "kiconthemes",
       "kio",
-      "kio-extras",
       "kitemmodels",
       "knewstuff",
       "kwidgetsaddons",
       "libkcddb",
-      "libksane"
+      "libksane",
+      "solid"
     ],
     "telly-skout": [
       "extra-cmake-modules",
@@ -6220,6 +6300,7 @@
       "kwindowsystem",
       "prison",
       "purpose",
+      "qcoro",
       "qqc2-desktop-style",
       "qtkeychain",
       "selenium-webdriver-at-spi"
@@ -6236,6 +6317,9 @@
       "kconfig",
       "kcoreaddons",
       "kcrash",
+      "kdev-php",
+      "kdevelop",
+      "kdevelop-pg-qt",
       "kdoctools",
       "ki18n",
       "kiconthemes",
@@ -6246,7 +6330,10 @@
       "kxmlgui"
     ],
     "union": [
-      "extra-cmake-modules"
+      "cxx-rust-cssparser",
+      "extra-cmake-modules",
+      "kiconthemes",
+      "kirigami"
     ],
     "upnp-lib-qt": [
       "extra-cmake-modules",
@@ -6375,5 +6462,5 @@
       "kwindowsystem"
     ]
   },
-  "version": "53cdc203"
+  "version": "723afe12"
 }
\ No newline at end of file
diff --git a/pkgs/kde/plasma/polkit-kde-agent-1/default.nix b/pkgs/kde/plasma/polkit-kde-agent-1/default.nix
index f87d21cd21b8..26e9f16d477c 100644
--- a/pkgs/kde/plasma/polkit-kde-agent-1/default.nix
+++ b/pkgs/kde/plasma/polkit-kde-agent-1/default.nix
@@ -2,6 +2,7 @@
   mkKdeDerivation,
   qtdeclarative,
   kirigami,
+  knotifications,
 }:
 mkKdeDerivation {
   pname = "polkit-kde-agent-1";
@@ -9,5 +10,6 @@ mkKdeDerivation {
   extraBuildInputs = [
     qtdeclarative
     kirigami
+    knotifications
   ];
 }
