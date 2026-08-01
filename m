From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kdePackages: metadata update
Date: Sat, 01 Aug 2026 21:02:19 +0000
Message-ID: <548209.patch.7b32a32c11be@nixpkgs.nixlore.dev>
In-Reply-To: <548209@nixpkgs.nixlore.dev>
References: <548209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548209/commits/7b32a32c11be2220b1b2b6739e52b76e04642f0f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/dependencies.json        | 459 +++++++-------------
 pkgs/kde/generated/licenses.json            |  35 +-
 pkgs/kde/generated/projects.json            |  88 +++-
 pkgs/kde/plasma/krdp/default.nix            |   3 -
 pkgs/kde/plasma/kscreen/default.nix         |   5 -
 pkgs/kde/plasma/ksshaskpass/default.nix     |   3 -
 pkgs/kde/plasma/ksystemstats/default.nix    |   2 -
 pkgs/kde/plasma/kwin/default.nix            |   3 -
 pkgs/kde/plasma/plasma-keyboard/default.nix |   4 -
 pkgs/kde/plasma/plasma-nm/default.nix       |   5 -
 pkgs/kde/plasma/print-manager/default.nix   |   2 -
 pkgs/kde/plasma/union/default.nix           |   5 -
 12 files changed, 269 insertions(+), 345 deletions(-)

diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index 95c6cd1002fa..72fd74aa4cbd 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -59,6 +59,38 @@
       "ktexttemplate",
       "prison"
     ],
+    "akonadi-e2e-tests": [
+      "akonadi",
+      "akonadi-calendar",
+      "akonadi-contacts",
+      "akonadi-mime",
+      "extra-cmake-modules",
+      "kcalendarcore",
+      "kcalutils",
+      "kcmutils",
+      "kcodecs",
+      "kconfig",
+      "kconfigwidgets",
+      "kcontacts",
+      "kdav",
+      "kdepim-runtime",
+      "kidentitymanagement",
+      "kimap",
+      "kio",
+      "kio-extras",
+      "kitemmodels",
+      "kldap",
+      "kmailtransport",
+      "kmbox",
+      "kmime",
+      "knotifications",
+      "knotifyconfig",
+      "ktextaddons",
+      "kwallet",
+      "kwindowsystem",
+      "libkgapi",
+      "qtkeychain"
+    ],
     "akonadi-import-wizard": [
       "akonadi",
       "extra-cmake-modules",
@@ -160,8 +192,7 @@
       "kirigami-addons",
       "kstatusnotifieritem",
       "kwidgetsaddons",
-      "kwindowsystem",
-      "kxmlgui"
+      "kwindowsystem"
     ],
     "amarok": [
       "extra-cmake-modules",
@@ -344,6 +375,10 @@
       "kpackage",
       "ksvg"
     ],
+    "auto-chmod": [
+      "extra-cmake-modules",
+      "ki18n"
+    ],
     "baloo": [
       "extra-cmake-modules",
       "kconfig",
@@ -422,6 +457,7 @@
       "kwindowsystem",
       "kxmlgui",
       "libplasma",
+      "plasma-workspace",
       "solid"
     ],
     "bluez-qt": [
@@ -534,6 +570,7 @@
       "kcoreaddons",
       "kdbusaddons",
       "kdiagram",
+      "kdoctools",
       "kguiaddons",
       "kholidays",
       "ki18n",
@@ -571,28 +608,15 @@
       "kxmlgui",
       "syntax-highlighting"
     ],
-    "cervisia": [
-      "extra-cmake-modules",
-      "kcompletion",
-      "kcoreaddons",
-      "kdbusaddons",
-      "kdesu",
-      "kdoctools",
-      "ki18n",
-      "kiconthemes",
-      "kitemviews",
-      "knotifications",
-      "kparts",
-      "ktextwidgets",
-      "kwidgetsaddons"
-    ],
     "chessament": [
       "extra-cmake-modules",
       "karchive",
       "kconfig",
       "kcoreaddons",
+      "kdoctools",
       "ki18n",
       "kiconthemes",
+      "kio",
       "kirigami",
       "kirigami-addons",
       "kitemmodels",
@@ -626,14 +650,6 @@
     "cxx-rust-cssparser": [
       "extra-cmake-modules"
     ],
-    "daykountdown": [
-      "extra-cmake-modules",
-      "kcoreaddons",
-      "ki18n",
-      "kio",
-      "kirigami",
-      "kwidgetsaddons"
-    ],
     "digikam": [
       "extra-cmake-modules",
       "kcalendarcore",
@@ -742,6 +758,8 @@
       "kdoctools",
       "ki18n",
       "kiconthemes",
+      "ktextaddons",
+      "kuserfeedback",
       "kwidgetsaddons",
       "kxmlgui",
       "syntax-highlighting"
@@ -811,7 +829,6 @@
       "kcalutils",
       "kcolorscheme",
       "kdiagram",
-      "kmime",
       "libkdepim"
     ],
     "falkon": [
@@ -1184,6 +1201,7 @@
     ],
     "kaichat": [
       "extra-cmake-modules",
+      "kcmutils",
       "kconfig",
       "kcoreaddons",
       "kcrash",
@@ -1200,7 +1218,8 @@
       "kwidgetsaddons",
       "kxmlgui",
       "purpose",
-      "sonnet"
+      "sonnet",
+      "syntax-highlighting"
     ],
     "kaichat-addons": [
       "extra-cmake-modules",
@@ -1218,6 +1237,7 @@
       "kio",
       "kirigami",
       "kirigami-addons",
+      "kitemmodels",
       "kquickimageeditor",
       "kwindowsystem",
       "prison",
@@ -1294,15 +1314,6 @@
       "kirigami-addons",
       "qqc2-desktop-style"
     ],
-    "kalternatives": [
-      "extra-cmake-modules",
-      "kconfigwidgets",
-      "kcoreaddons",
-      "ki18n",
-      "kiconthemes",
-      "kio",
-      "kwidgetsaddons"
-    ],
     "kalzium": [
       "extra-cmake-modules",
       "karchive",
@@ -1395,7 +1406,8 @@
       "ki18n",
       "kiconthemes",
       "kirigami",
-      "kirigami-addons"
+      "kirigami-addons",
+      "kirigami-app-components"
     ],
     "karton": [
       "extra-cmake-modules",
@@ -1403,6 +1415,7 @@
       "ki18n",
       "kiconthemes",
       "kirigami",
+      "kirigami-addons",
       "qqc2-desktop-style"
     ],
     "kasts": [
@@ -1422,9 +1435,6 @@
       "syndication",
       "threadweaver"
     ],
-    "kasync": [
-      "extra-cmake-modules"
-    ],
     "kate": [
       "breeze-icons",
       "extra-cmake-modules",
@@ -1664,6 +1674,11 @@
     "kconfig": [
       "extra-cmake-modules"
     ],
+    "kconfigeditor": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kirigami"
+    ],
     "kconfigwidgets": [
       "extra-cmake-modules",
       "kcodecs",
@@ -1702,14 +1717,6 @@
       "extra-cmake-modules",
       "kio"
     ],
-    "kdav2": [
-      "extra-cmake-modules",
-      "kcoreaddons"
-    ],
-    "kdb": [
-      "extra-cmake-modules",
-      "kcoreaddons"
-    ],
     "kdbusaddons": [
       "extra-cmake-modules"
     ],
@@ -1978,6 +1985,7 @@
       "kconfigwidgets",
       "kcoreaddons",
       "kglobalaccel",
+      "kguiaddons",
       "kholidays",
       "ki18n",
       "kio",
@@ -2038,42 +2046,6 @@
       "kwidgetsaddons",
       "kxmlgui"
     ],
-    "kdev-css": [
-      "extra-cmake-modules",
-      "kdevelop",
-      "kdevelop-pg-qt",
-      "ki18n",
-      "ktexteditor"
-    ],
-    "kdev-embedded": [
-      "extra-cmake-modules",
-      "kdevelop",
-      "ki18n",
-      "kitemmodels",
-      "knewstuff",
-      "ktexteditor",
-      "threadweaver"
-    ],
-    "kdev-executebrowser": [
-      "extra-cmake-modules",
-      "kdevelop",
-      "ki18n",
-      "kitemmodels",
-      "ktexteditor"
-    ],
-    "kdev-krazy2": [
-      "extra-cmake-modules",
-      "kdevelop",
-      "ki18n",
-      "kitemmodels",
-      "ktexteditor",
-      "threadweaver"
-    ],
-    "kdev-mercurial": [
-      "extra-cmake-modules",
-      "kdevelop",
-      "ki18n"
-    ],
     "kdev-php": [
       "extra-cmake-modules",
       "kcmutils",
@@ -2096,21 +2068,6 @@
       "kxmlgui",
       "threadweaver"
     ],
-    "kdev-ruby": [
-      "extra-cmake-modules",
-      "kdevelop",
-      "ki18n",
-      "ktexteditor"
-    ],
-    "kdev-upload": [
-      "extra-cmake-modules",
-      "kcmutils",
-      "kdevelop",
-      "ki18n",
-      "kio",
-      "kitemmodels",
-      "ktexteditor"
-    ],
     "kdev-valgrind": [
       "extra-cmake-modules",
       "kdevelop",
@@ -2118,20 +2075,6 @@
       "kitemmodels",
       "ktexteditor"
     ],
-    "kdev-verapp": [
-      "extra-cmake-modules",
-      "kdevelop",
-      "ki18n",
-      "ktexteditor"
-    ],
-    "kdev-xdebug": [
-      "extra-cmake-modules",
-      "kdev-executebrowser",
-      "kdevelop",
-      "ki18n",
-      "kitemmodels",
-      "ktexteditor"
-    ],
     "kdevelop": [
       "kcmutils",
       "kdevelop-pg-qt",
@@ -2212,6 +2155,19 @@
       "karchive",
       "ki18n"
     ],
+    "kdominate": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kconfigwidgets",
+      "kcoreaddons",
+      "kcrash",
+      "kdbusaddons",
+      "kdoctools",
+      "ki18n",
+      "kiconthemes",
+      "kxmlgui",
+      "libkdegames"
+    ],
     "kdsoap-ws-discovery-client": [
       "extra-cmake-modules",
       "kdsoap"
@@ -2242,9 +2198,20 @@
       "kiconthemes",
       "kirigami",
       "kirigami-addons",
+      "kirigami-app-components",
       "kitemmodels",
       "qqc2-desktop-style"
     ],
+    "kemoji": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "kcrash",
+      "kdbusaddons",
+      "ki18n",
+      "kirigami",
+      "kwindowsystem"
+    ],
     "keurocalc": [
       "extra-cmake-modules",
       "kconfig",
@@ -2267,15 +2234,12 @@
       "kconfigwidgets",
       "kcoreaddons",
       "kcrash",
-      "kdb",
       "kdoctools",
       "kguiaddons",
       "ki18n",
       "kiconthemes",
       "kio",
       "kitemviews",
-      "kproperty",
-      "kreport",
       "ktexteditor",
       "ktextwidgets",
       "kwidgetsaddons",
@@ -2341,14 +2305,6 @@
       "kxmlgui",
       "libkdegames"
     ],
-    "kgamma": [
-      "extra-cmake-modules",
-      "kcmutils",
-      "kconfig",
-      "kconfigwidgets",
-      "kdoctools",
-      "ki18n"
-    ],
     "kgeography": [
       "extra-cmake-modules",
       "kconfigwidgets",
@@ -2404,8 +2360,6 @@
       "extra-cmake-modules",
       "kconfig",
       "kcoreaddons",
-      "kcrash",
-      "kdbusaddons",
       "kglobalaccel",
       "kio",
       "kjobwidgets",
@@ -2498,19 +2452,6 @@
       "kwindowsystem",
       "kxmlgui"
     ],
-    "khipu": [
-      "analitza",
-      "extra-cmake-modules",
-      "kcoreaddons",
-      "kdoctools",
-      "kguiaddons",
-      "ki18n",
-      "kitemmodels",
-      "kitemviews",
-      "knewstuff",
-      "kwidgetsaddons",
-      "kxmlgui"
-    ],
     "kholidays": [
       "extra-cmake-modules"
     ],
@@ -2733,6 +2674,10 @@
       "ki18n",
       "kio"
     ],
+    "kio-snapshot": [
+      "extra-cmake-modules",
+      "kio"
+    ],
     "kio-stash": [
       "extra-cmake-modules",
       "kconfig",
@@ -2762,6 +2707,17 @@
       "kiconthemes",
       "kirigami"
     ],
+    "kirigami-app-components": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "kglobalaccel",
+      "kguiaddons",
+      "ki18n",
+      "kiconthemes",
+      "kirigami",
+      "kitemmodels"
+    ],
     "kirigami-gallery": [
       "extra-cmake-modules",
       "kirigami",
@@ -2781,16 +2737,6 @@
       "kxmlgui",
       "libkdegames"
     ],
-    "kirogi": [
-      "extra-cmake-modules",
-      "kconfigwidgets",
-      "kcoreaddons",
-      "kcrash",
-      "kdnssd",
-      "ki18n",
-      "kirigami",
-      "kirigami-addons"
-    ],
     "kitemmodels": [
       "extra-cmake-modules"
     ],
@@ -3038,6 +2984,16 @@
       "extra-cmake-modules",
       "kmime"
     ],
+    "kmcpclientinspector": [
+      "kcoreaddons",
+      "kcrash",
+      "kdoctools",
+      "ki18n",
+      "kiconthemes",
+      "knotifyconfig",
+      "ktextaddons",
+      "kxmlgui"
+    ],
     "kmenuedit": [
       "extra-cmake-modules",
       "kcrash",
@@ -3259,6 +3215,7 @@
       "kconfig",
       "kconfigwidgets",
       "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
       "kdeclarative",
       "kfilemetadata",
@@ -3266,6 +3223,7 @@
       "kio",
       "kirigami",
       "kirigami-addons",
+      "kirigami-app-components",
       "knotifications",
       "kquickimageeditor",
       "purpose"
@@ -3342,6 +3300,7 @@
       "kirigami",
       "kirigami-addons",
       "kitemmodels",
+      "libplasma",
       "qqc2-desktop-style"
     ],
     "kompare": [
@@ -3646,13 +3605,6 @@
       "kwidgetsaddons",
       "polkit-qt-1"
     ],
-    "kproperty": [
-      "extra-cmake-modules",
-      "kconfig",
-      "kcoreaddons",
-      "kguiaddons",
-      "kwidgetsaddons"
-    ],
     "kpty": [
       "extra-cmake-modules",
       "kcoreaddons",
@@ -3713,6 +3665,7 @@
       "kconfig",
       "kcrash",
       "kdbusaddons",
+      "kirigami-addons",
       "kpipewire",
       "kstatusnotifieritem",
       "qtkeychain"
@@ -3722,6 +3675,7 @@
       "kconfig",
       "kcoreaddons",
       "ki18n",
+      "kio",
       "kirigami",
       "kirigami-addons"
     ],
@@ -3751,14 +3705,6 @@
       "kwidgetsaddons",
       "kxmlgui"
     ],
-    "kreport": [
-      "extra-cmake-modules",
-      "kconfig",
-      "kcoreaddons",
-      "kguiaddons",
-      "kproperty",
-      "kwidgetsaddons"
-    ],
     "kretro": [
       "extra-cmake-modules",
       "kconfig",
@@ -3875,6 +3821,7 @@
       "ki18n",
       "kimageformats",
       "kirigami",
+      "kitemmodels",
       "kpackage",
       "kservice",
       "ksvg",
@@ -3883,7 +3830,8 @@
       "kxmlgui",
       "layer-shell-qt",
       "libkscreen",
-      "libplasma"
+      "libplasma",
+      "plasma5support"
     ],
     "kscreenlocker": [
       "extra-cmake-modules",
@@ -4002,8 +3950,8 @@
       "kcoreaddons",
       "kdoctools",
       "ki18n",
-      "kwallet",
-      "kwidgetsaddons"
+      "kwidgetsaddons",
+      "qtkeychain"
     ],
     "kstars": [
       "breeze-icons",
@@ -4070,6 +4018,7 @@
       "kcrash",
       "kio",
       "libksysguard",
+      "networkmanager-qt",
       "solid"
     ],
     "kteatime": [
@@ -4372,6 +4321,7 @@
       "kirigami",
       "kirigami-addons",
       "knotifications",
+      "krunner",
       "kweathercore",
       "libplasma"
     ],
@@ -4406,6 +4356,7 @@
       "knotifications",
       "kpackage",
       "kpipewire",
+      "krunner",
       "kscreenlocker",
       "kservice",
       "ksvg",
@@ -4421,43 +4372,6 @@
       "wayland",
       "wayland-protocols"
     ],
-    "kwin-x11": [
-      "aurorae",
-      "breeze",
-      "breeze-icons",
-      "extra-cmake-modules",
-      "kcmutils",
-      "kconfig",
-      "kconfigwidgets",
-      "kcoreaddons",
-      "kcrash",
-      "kdeclarative",
-      "kdecoration",
-      "kdoctools",
-      "kglobalaccel",
-      "kglobalacceld",
-      "ki18n",
-      "kidletime",
-      "kirigami",
-      "knewstuff",
-      "knighttime",
-      "knotifications",
-      "kpackage",
-      "kscreenlocker",
-      "kservice",
-      "ksvg",
-      "kwayland",
-      "kwidgetsaddons",
-      "kwindowsystem",
-      "kxmlgui",
-      "libplasma",
-      "libqaccessibilityclient",
-      "plasma-activities",
-      "plasma-wayland-protocols",
-      "plasma-workspace",
-      "wayland",
-      "wayland-protocols"
-    ],
     "kwin-zones": [
       "extra-cmake-modules",
       "kconfig",
@@ -4530,30 +4444,6 @@
       "kxmlgui",
       "purpose"
     ],
-    "latte-dock": [
-      "extra-cmake-modules",
-      "karchive",
-      "kcoreaddons",
-      "kcrash",
-      "kdbusaddons",
-      "kdeclarative",
-      "kdoctools",
-      "kglobalaccel",
-      "kguiaddons",
-      "ki18n",
-      "kiconthemes",
-      "kio",
-      "kirigami",
-      "knewstuff",
-      "knotifications",
-      "kwayland",
-      "kwidgetsaddons",
-      "kwindowsystem",
-      "kxmlgui",
-      "libplasma",
-      "plasma-activities",
-      "plasma-workspace"
-    ],
     "layer-shell-qt": [
       "extra-cmake-modules",
       "wayland",
@@ -4746,7 +4636,9 @@
       "kpackage",
       "kservice",
       "libplasma",
-      "networkmanager-qt"
+      "networkmanager-qt",
+      "plasma-workspace",
+      "plasma5support"
     ],
     "lokalize": [
       "extra-cmake-modules",
@@ -4798,6 +4690,10 @@
       "kmime",
       "pimcommon"
     ],
+    "mankalaengine": [
+      "extra-cmake-modules",
+      "ki18n"
+    ],
     "marble": [
       "extra-cmake-modules",
       "kconfig",
@@ -4808,12 +4704,6 @@
       "knewstuff",
       "kparts"
     ],
-    "mark": [
-      "extra-cmake-modules",
-      "kconfigwidgets",
-      "kcoreaddons",
-      "kxmlgui"
-    ],
     "markdownpart": [
       "extra-cmake-modules",
       "ki18n",
@@ -4829,8 +4719,11 @@
       "kiconthemes",
       "kirigami",
       "kirigami-addons",
+      "kitemmodels",
       "kmime",
-      "knotifications"
+      "knotifications",
+      "kwindowsystem",
+      "syntax-highlighting"
     ],
     "massif-visualizer": [
       "extra-cmake-modules",
@@ -4998,6 +4891,7 @@
       "kdoctools",
       "ki18n",
       "kirigami",
+      "kirigami-addons",
       "qqc2-desktop-style"
     ],
     "modemmanager-qt": [
@@ -5060,6 +4954,7 @@
     ],
     "okteta": [
       "extra-cmake-modules",
+      "karchive",
       "kbookmarks",
       "kcompletion",
       "kconfigwidgets",
@@ -5366,7 +5261,6 @@
       "extra-cmake-modules",
       "kaccounts-integration",
       "kactivitymanagerd",
-      "kauth",
       "kcmutils",
       "kcodecs",
       "kcompletion",
@@ -5474,7 +5368,6 @@
       "kstatusnotifieritem",
       "kwidgetsaddons",
       "kwindowsystem",
-      "kxmlgui",
       "wayland"
     ],
     "plasma-keyboard": [
@@ -5482,7 +5375,9 @@
       "kcmutils",
       "kconfig",
       "kcoreaddons",
-      "ki18n"
+      "kcrash",
+      "ki18n",
+      "libplasma"
     ],
     "plasma-login-manager": [
       "extra-cmake-modules",
@@ -5524,6 +5419,7 @@
       "plasma-nm",
       "plasma-pa",
       "plasma-workspace",
+      "powerdevil",
       "qqc2-breeze-style"
     ],
     "plasma-nano": [
@@ -5551,13 +5447,12 @@
       "kdeclarative",
       "ki18n",
       "kio",
+      "kirigami-addons",
       "kjobwidgets",
       "knotifications",
       "kpackage",
       "kquickcharts",
       "kservice",
-      "ksvg",
-      "kwallet",
       "kwidgetsaddons",
       "kwindowsystem",
       "libplasma",
@@ -5565,6 +5460,7 @@
       "networkmanager-qt",
       "prison",
       "qcoro",
+      "qtkeychain",
       "solid"
     ],
     "plasma-pa": [
@@ -5601,27 +5497,6 @@
       "kirigami-addons",
       "kpeople"
     ],
-    "plasma-remotecontrollers": [
-      "kcmutils",
-      "kcodecs",
-      "kcompletion",
-      "kconfig",
-      "kconfigwidgets",
-      "kcoreaddons",
-      "ki18n",
-      "kio",
-      "kjobwidgets",
-      "knotifications",
-      "kpackage",
-      "kservice",
-      "kstatusnotifieritem",
-      "kwidgetsaddons",
-      "kwindowsystem",
-      "libplasma",
-      "plasma-workspace",
-      "solid",
-      "wayland"
-    ],
     "plasma-sdk": [
       "extra-cmake-modules",
       "karchive",
@@ -5660,7 +5535,8 @@
       "kdbusaddons",
       "ki18n",
       "kirigami-addons",
-      "kitemmodels"
+      "kitemmodels",
+      "qqc2-desktop-style"
     ],
     "plasma-setup": [
       "extra-cmake-modules",
@@ -5732,7 +5608,9 @@
       "extra-cmake-modules",
       "kcmutils",
       "kcoreaddons",
+      "kcrash",
       "kdbusaddons",
+      "kglobalaccel",
       "ki18n",
       "kio",
       "kirigami",
@@ -5803,6 +5681,7 @@
       "libksysguard",
       "libplasma",
       "milou",
+      "networkmanager-qt",
       "packagekit-qt",
       "plasma-activities",
       "plasma-activities-stats",
@@ -5923,14 +5802,18 @@
       "kconfigwidgets",
       "kcoreaddons",
       "kdbusaddons",
+      "kdeclarative",
       "ki18n",
       "kio",
       "kirigami",
       "kirigami-addons",
+      "kitemmodels",
       "knotifications",
       "kwidgetsaddons",
       "kwindowsystem",
-      "libplasma"
+      "libplasma",
+      "plasma-workspace",
+      "qqc2-desktop-style"
     ],
     "prison": [
       "extra-cmake-modules",
@@ -6010,7 +5893,14 @@
       "knotifications",
       "kservice",
       "networkmanager-qt",
-      "prison"
+      "prison",
+      "purpose"
+    ],
+    "qrtfreader": [
+      "extra-cmake-modules"
+    ],
+    "qxmpp": [
+      "extra-cmake-modules"
     ],
     "rattlesnake": [
       "extra-cmake-modules",
@@ -6114,15 +6004,6 @@
       "sonnet",
       "syntax-highlighting"
     ],
-    "samba-mounter": [
-      "extra-cmake-modules",
-      "kauth",
-      "kcmutils",
-      "kconfig",
-      "ki18n",
-      "kio",
-      "solid"
-    ],
     "sddm-kcm": [
       "extra-cmake-modules",
       "karchive",
@@ -6478,6 +6359,8 @@
     "union": [
       "cxx-rust-cssparser",
       "extra-cmake-modules",
+      "kcolorscheme",
+      "kcoreaddons",
       "kiconthemes",
       "kirigami"
     ],
@@ -6518,23 +6401,6 @@
       "mauikit-accounts",
       "mauikit-filebrowsing"
     ],
-    "wacomtablet": [
-      "extra-cmake-modules",
-      "kcmutils",
-      "kconfig",
-      "kcoreaddons",
-      "kdbusaddons",
-      "kdoctools",
-      "kglobalaccel",
-      "ki18n",
-      "kio",
-      "knotifications",
-      "kwidgetsaddons",
-      "kwindowsystem",
-      "kxmlgui",
-      "libplasma",
-      "plasma5support"
-    ],
     "washipad": [
       "extra-cmake-modules",
       "kcoreaddons",
@@ -6577,6 +6443,15 @@
       "knotifications",
       "kwayland"
     ],
+    "xwaylandvideobridge": [
+      "extra-cmake-modules",
+      "kcoreaddons",
+      "kcrash",
+      "ki18n",
+      "kpipewire",
+      "kstatusnotifieritem",
+      "kwindowsystem"
+    ],
     "yakuake": [
       "extra-cmake-modules",
       "karchive",
@@ -6610,5 +6485,5 @@
       "kwindowsystem"
     ]
   },
-  "version": "a9cc2f9b"
+  "version": "929dcd4d"
 }
\ No newline at end of file
diff --git a/pkgs/kde/generated/licenses.json b/pkgs/kde/generated/licenses.json
index f7210a6880d8..cf2383a40669 100644
--- a/pkgs/kde/generated/licenses.json
+++ b/pkgs/kde/generated/licenses.json
@@ -39,7 +39,8 @@
     "BSD-3-Clause",
     "CC0-1.0",
     "GPL-2.0-or-later",
-    "LicenseRef-Qt-Commercial-exception-1.0"
+    "LicenseRef-Qt-Commercial-exception-1.0",
+    "MIT"
   ],
   "akonadi-contacts": [
     "BSD-3-Clause",
@@ -383,6 +384,7 @@
     "MIT"
   ],
   "dolphin-plugins": [
+    "BSD-3-Clause",
     "CC0-1.0",
     "GPL-2.0-or-later"
   ],
@@ -1009,6 +1011,7 @@
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL",
     "LicenseRef-KDE-Accepted-LGPL",
+    "MIT",
     "Qt-Commercial-exception-1.0"
   ],
   "kdepim-runtime": [
@@ -1024,7 +1027,8 @@
     "LGPL-2.1-or-later",
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL",
-    "LicenseRef-KDE-Accepted-LGPL"
+    "LicenseRef-KDE-Accepted-LGPL",
+    "MIT"
   ],
   "kdeplasma-addons": [
     "BSD-2-Clause",
@@ -1134,6 +1138,11 @@
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-LGPL"
   ],
+  "kdominate": [
+    "BSD-3-Clause",
+    "CC0-1.0",
+    "GPL-2.0-or-later"
+  ],
   "keditbookmarks": [
     "BSD-2-Clause",
     "BSD-3-Clause",
@@ -1145,6 +1154,16 @@
     "LGPL-2.0-or-later",
     "LicenseRef-KDE-Accepted-GPL"
   ],
+  "keepsecret": [
+    "BSD-2-Clause",
+    "BSD-3-Clause",
+    "CC-BY-4.0",
+    "CC0-1.0",
+    "FSFAP",
+    "GPL-2.0-or-later",
+    "LGPL-2.0-or-later",
+    "LGPL-2.1-or-later"
+  ],
   "keysmith": [
     "BSD-2-Clause",
     "BSD-3-Clause",
@@ -1157,8 +1176,11 @@
     "LicenseRef-KDE-Accepted-LGPL"
   ],
   "kfilemetadata": [
+    "BSD-2-Clause",
     "BSD-3-Clause",
+    "CC-BY-SA-4.0",
     "CC0-1.0",
+    "LGPL-2.0-or-later",
     "LGPL-2.1-only",
     "LGPL-2.1-or-later",
     "LGPL-3.0-only",
@@ -1657,6 +1679,7 @@
     "CC-BY-4.0",
     "CC0-1.0",
     "GPL-2.0-only",
+    "GPL-2.0-or-later",
     "GPL-3.0-only",
     "LGPL-2.0-or-later",
     "LGPL-2.1-only",
@@ -2525,10 +2548,14 @@
     "LGPL-2.1-or-later",
     "LGPL-3.0-only",
     "LicenseRef-KDE-Accepted-GPL",
-    "LicenseRef-KDE-Accepted-LGPL"
+    "LicenseRef-KDE-Accepted-LGPL",
+    "MIT"
   ],
   "minuet": [
-    "CC0-1.0"
+    "BSD-2-Clause",
+    "CC0-1.0",
+    "GPL-2.0-or-later",
+    "LGPL-2.0-or-later"
   ],
   "modemmanager-qt": [
     "BSD-3-Clause",
diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index f873a3b645f8..43ee4c5bad80 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -27,7 +27,7 @@
     "description": null,
     "name": "accounts-qt",
     "project_path": "third-party/libaccounts-qt",
-    "repo_path": null
+    "repo_path": "third-party/libaccounts-qt"
   },
   "activities-support": {
     "description": "Plugins for 3rd party applications to be able to support activities and Share Like Connect.",
@@ -297,7 +297,7 @@
     "description": null,
     "name": "appstream-qt",
     "project_path": "third-party/appstream",
-    "repo_path": null
+    "repo_path": "third-party/appstream"
   },
   "appstream-runner": {
     "description": "KRunner plugin for looking up the search into the software database to suggest software that wasn't found.",
@@ -705,7 +705,7 @@
     "description": null,
     "name": "cmark",
     "project_path": "third-party/cmark",
-    "repo_path": null
+    "repo_path": "third-party/cmark"
   },
   "cmetronome": {
     "description": "Command line metronome",
@@ -1019,6 +1019,12 @@
     "project_path": "kdesupport/emerge-history",
     "repo_path": "unmaintained/emerge-history"
   },
+  "etc-factory": {
+    "description": "Tool for ensuring factory supplied changes apply to /etc",
+    "name": "etc-factory",
+    "project_path": "kde-linux/etc-factory",
+    "repo_path": "kde-linux/etc-factory"
+  },
   "eventviews": {
     "description": "Library for displaying and creating events and calendars",
     "name": "eventviews",
@@ -1179,7 +1185,7 @@
     "description": null,
     "name": "gpgme",
     "project_path": "third-party/gpgme",
-    "repo_path": null
+    "repo_path": "third-party/gpgme"
   },
   "gpgmepp-legacy": {
     "description": "GPGME++ Library",
@@ -1817,6 +1823,12 @@
     "project_path": "sdk/kde-builder",
     "repo_path": "sdk/kde-builder"
   },
+  "kde-buildstream": {
+    "description": "Buildstream definitions for KDE software",
+    "name": "kde-buildstream",
+    "project_path": "packaging/kde-buildstream",
+    "repo_path": "packaging/kde-buildstream"
+  },
   "kde-cli-tools": {
     "description": "Tools based on KDE Frameworks 5 to better interact with the system",
     "name": "kde-cli-tools",
@@ -1859,12 +1871,24 @@
     "project_path": "kde-linux/kde-linux",
     "repo_path": "kde-linux/kde-linux"
   },
+  "kde-linux-containers": {
+    "description": "Container images for KDE Linux",
+    "name": "kde-linux-containers",
+    "project_path": "kde-linux/kde-linux-containers",
+    "repo_path": "kde-linux/kde-linux-containers"
+  },
   "kde-linux-packages": {
     "description": "Packages for KDE Linux",
     "name": "kde-linux-packages",
     "project_path": "kde-linux/kde-linux-packages",
     "repo_path": "kde-linux/kde-linux-packages"
   },
+  "kde-linux-sysupdated": {
+    "description": "Delta downloads negotiator between systemd and our download servers",
+    "name": "kde-linux-sysupdated",
+    "project_path": "kde-linux/kde-linux-sysupdated",
+    "repo_path": "kde-linux/kde-linux-sysupdated"
+  },
   "kde-nomodeset": {
     "description": "Safe Graphics Mode Startup Utility",
     "name": "kde-nomodeset",
@@ -2517,7 +2541,7 @@
     "description": null,
     "name": "kdsoap",
     "project_path": "third-party/kdsoap",
-    "repo_path": null
+    "repo_path": "third-party/kdsoap"
   },
   "kdsoap-ws-discovery-client": {
     "description": "Library for finding WS-Discovery devices in the network using Qt5 and KDSoap.",
@@ -2579,6 +2603,12 @@
     "project_path": "books/kf5book",
     "repo_path": "documentation/kf5book"
   },
+  "kf6-workboard": {
+    "description": "Project to track the development of Frameworks for Qt 6",
+    "name": "kf6-workboard",
+    "project_path": "frameworks/kf6-workboard",
+    "repo_path": "frameworks/kf6-workboard"
+  },
   "kfilemetadata": {
     "description": "A library for extracting file metadata",
     "name": "kfilemetadata",
@@ -2879,6 +2909,12 @@
     "project_path": "network/kio-s3",
     "repo_path": "network/kio-s3"
   },
+  "kio-snapshot": {
+    "description": "Btrfs Filesystem snapshot integration for KDE applications",
+    "name": "kio-snapshot",
+    "project_path": "base/kio-snapshot",
+    "repo_path": "system/kio-snapshot"
+  },
   "kio-stash": {
     "description": "Virtual folder to simplify file selection in non-contiguous folder trees",
     "name": "kio-stash",
@@ -4581,7 +4617,7 @@
     "description": null,
     "name": "libgpg-error",
     "project_path": "third-party/libgpg-error",
-    "repo_path": null
+    "repo_path": "third-party/libgpg-error"
   },
   "libgravatar": {
     "description": "Library that provides Gravatar support",
@@ -4803,7 +4839,7 @@
     "description": null,
     "name": "libquotient",
     "project_path": "third-party/libquotient",
-    "repo_path": null
+    "repo_path": "third-party/libquotient"
   },
   "libqzeitgeist": {
     "description": "A Qt interface to the Zeitgeist event tracking system",
@@ -5487,7 +5523,7 @@
     "description": null,
     "name": "packagekit-qt",
     "project_path": "third-party/packagekit-qt",
-    "repo_path": null
+    "repo_path": "third-party/packagekit-qt"
   },
   "pairs": {
     "description": "A memory and pairs game by KDE",
@@ -6051,7 +6087,7 @@
     "description": null,
     "name": "poppler",
     "project_path": "third-party/poppler",
-    "repo_path": null
+    "repo_path": "third-party/poppler"
   },
   "powerdevil": {
     "description": "Manages the power consumption settings of a Plasma shell",
@@ -6147,7 +6183,7 @@
     "description": null,
     "name": "qcoro",
     "project_path": "third-party/qcoro",
-    "repo_path": null
+    "repo_path": "third-party/qcoro"
   },
   "qml-lsp": {
     "description": "Collection of QML tools, including qml-lsp, qml-dap, and qml-refactor-fairy",
@@ -6171,7 +6207,7 @@
     "description": null,
     "name": "qmltermwidget",
     "project_path": "third-party/qmltermwidget",
-    "repo_path": null
+    "repo_path": "third-party/qmltermwidget"
   },
   "qmlweb": {
     "description": "QmlWeb JavaScript Library",
@@ -6197,6 +6233,12 @@
     "project_path": "utilities/qrca",
     "repo_path": "utilities/qrca"
   },
+  "qrtfreader": {
+    "description": "QRtfReader is a library for reading Rtf documents",
+    "name": "qrtfreader",
+    "project_path": "libraries/qrtfreader",
+    "repo_path": "libraries/qrtfreader"
+  },
   "qt1": {
     "description": "Historical copy of Qt 1, adapted to compile on modern systems (circa. 2016)",
     "name": "qt1",
@@ -6231,7 +6273,7 @@
     "description": null,
     "name": "qtkeychain",
     "project_path": "third-party/qtkeychain",
-    "repo_path": null
+    "repo_path": "third-party/qtkeychain"
   },
   "qtruby": {
     "description": "Ruby bindings for the Qt libraries.",
@@ -6429,7 +6471,7 @@
     "description": null,
     "name": "signond",
     "project_path": "third-party/signond",
-    "repo_path": null
+    "repo_path": "third-party/signond"
   },
   "silk": {
     "description": "Utilities and libraries for the integration of online content and communication into the user experience.",
@@ -6761,6 +6803,12 @@
     "project_path": "sysadmin/bugzilla-bot",
     "repo_path": "sysadmin/bugzilla-bot"
   },
+  "sysadmin-buildstream-management": {
+    "description": "Contains all management jobs and other data needed to run Buildstream builds",
+    "name": "sysadmin-buildstream-management",
+    "project_path": "sysadmin/buildstream-management",
+    "repo_path": "sysadmin/buildstream-management"
+  },
   "sysadmin-ci-images": {
     "description": "Images for use on the KDE CI System",
     "name": "sysadmin-ci-images",
@@ -6815,6 +6863,12 @@
     "project_path": "sysadmin/sysadmin-docs",
     "repo_path": "sysadmin/sysadmin-docs"
   },
+  "sysadmin-flatpak-external-data-checker-kde": {
+    "description": "Tool for checking for outdated or broken links of external data in Flatpak manifests (customised for KDE)",
+    "name": "sysadmin-flatpak-external-data-checker-kde",
+    "project_path": "sysadmin/flatpak-external-data-checker-kde",
+    "repo_path": "sysadmin/flatpak-external-data-checker-kde"
+  },
   "sysadmin-geoip-service-backend": {
     "description": "GeoIP resolution service",
     "name": "sysadmin-geoip-service-backend",
@@ -7059,7 +7113,7 @@
     "description": null,
     "name": "taglib",
     "project_path": "third-party/taglib",
-    "repo_path": null
+    "repo_path": "third-party/taglib"
   },
   "telepathy-kdeconnect": {
     "description": "KDE Connect connection manager for Telepathy.",
@@ -7221,13 +7275,13 @@
     "description": null,
     "name": "wayland",
     "project_path": "third-party/wayland",
-    "repo_path": null
+    "repo_path": "third-party/wayland"
   },
   "wayland-protocols": {
     "description": null,
     "name": "wayland-protocols",
     "project_path": "third-party/wayland-protocols",
-    "repo_path": null
+    "repo_path": "third-party/wayland-protocols"
   },
   "websites-20years-kde-org": {
     "description": "Website for the \"20 years of KDE\" book - 20years.kde.org",
@@ -8685,6 +8739,6 @@
     "description": null,
     "name": "zxing-cpp",
     "project_path": "third-party/zxing-cpp",
-    "repo_path": null
+    "repo_path": "third-party/zxing-cpp"
   }
 }
\ No newline at end of file
diff --git a/pkgs/kde/plasma/krdp/default.nix b/pkgs/kde/plasma/krdp/default.nix
index 5f41a9783974..1f477f7f9aea 100644
--- a/pkgs/kde/plasma/krdp/default.nix
+++ b/pkgs/kde/plasma/krdp/default.nix
@@ -6,7 +6,6 @@
   pam,
   pkg-config,
   qtwayland,
-  kirigami-addons,
   freerdp,
 }:
 mkKdeDerivation {
@@ -22,8 +21,6 @@ mkKdeDerivation {
   extraBuildInputs = [
     qtwayland
 
-    kirigami-addons
-
     freerdp
     pam
   ];
diff --git a/pkgs/kde/plasma/kscreen/default.nix b/pkgs/kde/plasma/kscreen/default.nix
index 1d543af28794..d411c426a37e 100644
--- a/pkgs/kde/plasma/kscreen/default.nix
+++ b/pkgs/kde/plasma/kscreen/default.nix
@@ -3,8 +3,6 @@
   pkg-config,
   qtsensors,
   qtwayland,
-  kitemmodels,
-  plasma5support,
   wayland-protocols,
   dbus,
 }:
@@ -17,9 +15,6 @@ mkKdeDerivation {
     qtsensors
     qtwayland
 
-    kitemmodels
-    plasma5support
-
     wayland-protocols
   ];
 
diff --git a/pkgs/kde/plasma/ksshaskpass/default.nix b/pkgs/kde/plasma/ksshaskpass/default.nix
index b41f6d2d62bc..5ab83e997019 100644
--- a/pkgs/kde/plasma/ksshaskpass/default.nix
+++ b/pkgs/kde/plasma/ksshaskpass/default.nix
@@ -1,11 +1,8 @@
 {
   mkKdeDerivation,
-  qtkeychain,
 }:
 mkKdeDerivation {
   pname = "ksshaskpass";
 
-  extraBuildInputs = [ qtkeychain ];
-
   meta.mainProgram = "ksshaskpass";
 }
diff --git a/pkgs/kde/plasma/ksystemstats/default.nix b/pkgs/kde/plasma/ksystemstats/default.nix
index f4ab0c0d6941..e6731cbc0bb1 100644
--- a/pkgs/kde/plasma/ksystemstats/default.nix
+++ b/pkgs/kde/plasma/ksystemstats/default.nix
@@ -2,7 +2,6 @@
   mkKdeDerivation,
   pkg-config,
   libksysguard,
-  networkmanager-qt,
   lm_sensors,
   libnl,
 }:
@@ -15,7 +14,6 @@ mkKdeDerivation {
 
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
-    networkmanager-qt
     lm_sensors
     libnl
   ];
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index 4e6e471ddc42..55538a99fba5 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -16,7 +16,6 @@
   libgbm,
   lcms2,
   pipewire,
-  krunner,
   python3,
 }:
 mkKdeDerivation {
@@ -48,8 +47,6 @@ mkKdeDerivation {
     qtvirtualkeyboard
     qtwayland
 
-    krunner
-
     libgbm
     lcms2
     libcanberra
diff --git a/pkgs/kde/plasma/plasma-keyboard/default.nix b/pkgs/kde/plasma/plasma-keyboard/default.nix
index 06f738ae1074..be510d3ef01d 100644
--- a/pkgs/kde/plasma/plasma-keyboard/default.nix
+++ b/pkgs/kde/plasma/plasma-keyboard/default.nix
@@ -2,7 +2,6 @@
   mkKdeDerivation,
   pkg-config,
   qtvirtualkeyboard,
-  libplasma,
   wayland-protocols,
 }:
 mkKdeDerivation {
@@ -14,9 +13,6 @@ mkKdeDerivation {
 
   extraBuildInputs = [
     qtvirtualkeyboard
-
-    libplasma
-
     wayland-protocols
   ];
 
diff --git a/pkgs/kde/plasma/plasma-nm/default.nix b/pkgs/kde/plasma/plasma-nm/default.nix
index f260e12d8087..d38a8f24c85b 100644
--- a/pkgs/kde/plasma/plasma-nm/default.nix
+++ b/pkgs/kde/plasma/plasma-nm/default.nix
@@ -3,9 +3,7 @@
   mkKdeDerivation,
   replaceVars,
   pkg-config,
-  qtkeychain,
   qtwebengine,
-  kirigami-addons,
   mobile-broadband-provider-info,
   openconnect,
   openvpn,
@@ -23,11 +21,8 @@ mkKdeDerivation {
 
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
-    qtkeychain
     qtwebengine
     mobile-broadband-provider-info
     openconnect
   ];
-
-  extraPropagatedBuildInputs = [ kirigami-addons ];
 }
diff --git a/pkgs/kde/plasma/print-manager/default.nix b/pkgs/kde/plasma/print-manager/default.nix
index 35409087d6b1..30bca59ed273 100644
--- a/pkgs/kde/plasma/print-manager/default.nix
+++ b/pkgs/kde/plasma/print-manager/default.nix
@@ -1,6 +1,5 @@
 {
   mkKdeDerivation,
-  kdeclarative,
   cups,
 }:
 mkKdeDerivation {
@@ -8,7 +7,6 @@ mkKdeDerivation {
 
   # FIXME: cups-smb?
   extraBuildInputs = [
-    kdeclarative
     cups
   ];
 }
diff --git a/pkgs/kde/plasma/union/default.nix b/pkgs/kde/plasma/union/default.nix
index b9d29eb91afe..11e082b0b161 100644
--- a/pkgs/kde/plasma/union/default.nix
+++ b/pkgs/kde/plasma/union/default.nix
@@ -1,11 +1,6 @@
 {
   mkKdeDerivation,
-  kcoreaddons,
 }:
 mkKdeDerivation {
   pname = "union";
-
-  extraBuildInputs = [
-    kcoreaddons
-  ];
 }
