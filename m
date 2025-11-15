From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages: metadata update
Date: Sat, 15 Nov 2025 09:41:06 +0000
Message-ID: <461860.patch.fe70fbf8f16a@nixpkgs.nixlore.dev>
In-Reply-To: <461860@nixpkgs.nixlore.dev>
References: <461860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461860/commits/fe70fbf8f16a948d1099028b33eb9280dc474538
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gear/kdenetwork-filesharing/default.nix   |   2 -
 pkgs/kde/gear/keysmith/default.nix            |   2 -
 pkgs/kde/generated/dependencies.json          |  33 ++--
 pkgs/kde/generated/projects.json              | 176 ++++++++++++++++--
 pkgs/kde/plasma/systemsettings/default.nix    |   4 -
 5 files changed, 174 insertions(+), 43 deletions(-)

diff --git a/pkgs/kde/gear/kdenetwork-filesharing/default.nix b/pkgs/kde/gear/kdenetwork-filesharing/default.nix
index b72f4af7b955..0f51019ab274 100644
--- a/pkgs/kde/gear/kdenetwork-filesharing/default.nix
+++ b/pkgs/kde/gear/kdenetwork-filesharing/default.nix
@@ -3,7 +3,6 @@
   mkKdeDerivation,
   replaceVars,
   qtdeclarative,
-  kauth,
   samba,
   shadow,
 }:
@@ -22,7 +21,6 @@ mkKdeDerivation {
 
   extraBuildInputs = [
     qtdeclarative
-    kauth
   ];
 
   # We can't actually install samba via PackageKit, so let's not confuse users any more than we have to
diff --git a/pkgs/kde/gear/keysmith/default.nix b/pkgs/kde/gear/keysmith/default.nix
index 2e65c6572a34..d73c66fdd6f3 100644
--- a/pkgs/kde/gear/keysmith/default.nix
+++ b/pkgs/kde/gear/keysmith/default.nix
@@ -1,7 +1,6 @@
 {
   mkKdeDerivation,
   qtsvg,
-  kirigami-addons,
   pkg-config,
   libsodium,
 }:
@@ -15,7 +14,6 @@ mkKdeDerivation {
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qtsvg
-    kirigami-addons
     libsodium
   ];
   meta.mainProgram = "keysmith";
diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index bf2aada9b34b..30af08e22ceb 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -1818,6 +1818,7 @@
     ],
     "kdenetwork-filesharing": [
       "extra-cmake-modules",
+      "kauth",
       "kcompletion",
       "kcoreaddons",
       "ki18n",
@@ -2252,6 +2253,7 @@
       "kguiaddons",
       "ki18n",
       "kirigami",
+      "kirigami-addons",
       "kwidgetsaddons",
       "kwindowsystem",
       "prison",
@@ -2660,7 +2662,6 @@
       "ki18n",
       "kio",
       "libkexiv2",
-      "phonon",
       "plasma-activities",
       "plasma-activities-stats",
       "qcoro",
@@ -2754,16 +2755,6 @@
       "kirigami",
       "kirigami-addons"
     ],
-    "kiss": [
-      "extra-cmake-modules",
-      "kconfig",
-      "kcoreaddons",
-      "ki18n",
-      "kpackage",
-      "libkscreen",
-      "plasma-desktop",
-      "plasma-workspace"
-    ],
     "kitemmodels": [
       "extra-cmake-modules"
     ],
@@ -3418,11 +3409,6 @@
       "kwindowsystem",
       "kxmlgui"
     ],
-    "kontainer": [
-      "extra-cmake-modules",
-      "ki18n",
-      "kio"
-    ],
     "kontrast": [
       "extra-cmake-modules",
       "futuresql",
@@ -5579,6 +5565,16 @@
       "kirigami-addons",
       "kitemmodels"
     ],
+    "plasma-setup": [
+      "extra-cmake-modules",
+      "kconfig",
+      "kcoreaddons",
+      "ki18n",
+      "kpackage",
+      "libkscreen",
+      "plasma-desktop",
+      "plasma-workspace"
+    ],
     "plasma-systemmonitor": [
       "attica",
       "extra-cmake-modules",
@@ -5698,7 +5694,6 @@
       "kstatusnotifieritem",
       "ktexteditor",
       "ktextwidgets",
-      "kunitconversion",
       "kuserfeedback",
       "kwallet",
       "kwayland",
@@ -6269,6 +6264,7 @@
     ],
     "systemsettings": [
       "extra-cmake-modules",
+      "kauth",
       "kcmutils",
       "kcolorscheme",
       "kconfig",
@@ -6282,7 +6278,6 @@
       "kirigami",
       "kitemmodels",
       "kitemviews",
-      "knotifications",
       "krunner",
       "kservice",
       "kwidgetsaddons",
@@ -6515,5 +6510,5 @@
       "kwindowsystem"
     ]
   },
-  "version": "4fa0d47e"
+  "version": "0bb9fa37"
 }
\ No newline at end of file
diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index ec7937b31351..0ede96a3babd 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -1103,6 +1103,12 @@
     "project_path": "edu/gcompris-data",
     "repo_path": "education/gcompris-data"
   },
+  "gcompris-teachers-handbook": {
+    "description": "Official documentation for the GCompris-teachers tool",
+    "name": "gcompris-teachers-handbook",
+    "project_path": "documentation/gcompris-teachers-handbook",
+    "repo_path": "documentation/gcompris-teachers-handbook"
+  },
   "geonames-data": {
     "description": "Cache of geo name exports from geonames.org",
     "name": "geonames-data",
@@ -2873,12 +2879,6 @@
     "project_path": "base/kirogi",
     "repo_path": "utilities/kirogi"
   },
-  "kiss": {
-    "description": "KDE Initial System Setup",
-    "name": "kiss",
-    "project_path": "plasma/kiss",
-    "repo_path": "plasma/kiss"
-  },
   "kitemmodels": {
     "description": "KItemModels",
     "name": "kitemmodels",
@@ -3335,12 +3335,6 @@
     "project_path": "pim/kontactinterface",
     "repo_path": "pim/kontactinterface"
   },
-  "kontainer": {
-    "description": "Qt DistroBox GUI",
-    "name": "kontainer",
-    "project_path": "sysadmin/kontainer",
-    "repo_path": "system/kontainer"
-  },
   "kontaminuti": {
     "description": "Kontaminuti is a simple helper utility to time your activities according to the Pomodoro Technique.",
     "name": "kontaminuti",
@@ -3758,8 +3752,8 @@
   "krita-marketing": {
     "description": "Working together to creating marketing and introduction documents for Krita",
     "name": "krita-marketing",
-    "project_path": "others/krita-marketing",
-    "repo_path": "unmaintained/krita-marketing"
+    "project_path": "graphics/krita-marketing",
+    "repo_path": "graphics/krita-marketing"
   },
   "krita-pyramidalsharpening": {
     "description": "Use a pyramid to reconstruct a sharper image.",
@@ -4451,6 +4445,12 @@
     "project_path": "graphics/kxstitch",
     "repo_path": "graphics/kxstitch"
   },
+  "l10n-templates": {
+    "description": "Templates for localization of KDE software",
+    "name": "l10n-templates",
+    "project_path": "localization/l10n-templates",
+    "repo_path": "localization/l10n-templates"
+  },
   "labplot": {
     "description": "LabPlot is a FREE, open source and cross-platform Data Visualization and Analysis software accessible to everyone.",
     "name": "labplot",
@@ -4823,6 +4823,12 @@
     "project_path": "base/mark",
     "repo_path": "education/mark"
   },
+  "markdown-gettext": {
+    "description": "Command Line program to do i18n and l10n for individual Markdown files.",
+    "name": "markdown-gettext",
+    "project_path": "sdk/markdown-gettext",
+    "repo_path": "sdk/markdown-gettext"
+  },
   "markdownpart": {
     "description": "KPart for rendering Markdown content",
     "name": "markdownpart",
@@ -5009,6 +5015,18 @@
     "project_path": "libs/md4qt",
     "repo_path": "libraries/md4qt"
   },
+  "mdit-py-hugo": {
+    "description": "mdit-py-hugo",
+    "name": "mdit-py-hugo",
+    "project_path": "sdk/mdit-py-hugo",
+    "repo_path": "sdk/mdit-py-hugo"
+  },
+  "mdit-py-i18n": {
+    "description": "Markdown i18n and l10n using markdown-it-py",
+    "name": "mdit-py-i18n",
+    "project_path": "sdk/mdit-py-i18n",
+    "repo_path": "sdk/mdit-py-i18n"
+  },
   "melon": {
     "description": "Desktop QML file manager",
     "name": "melon",
@@ -5789,6 +5807,12 @@
     "project_path": "base/plasma-settings",
     "repo_path": "plasma-mobile/plasma-settings"
   },
+  "plasma-setup": {
+    "description": "Plasma first run setup tool",
+    "name": "plasma-setup",
+    "project_path": "workspace/plasma-setup",
+    "repo_path": "plasma/plasma-setup"
+  },
   "plasma-simplemenu": {
     "description": "Simplified menu for your Plasma Desktop",
     "name": "plasma-simplemenu",
@@ -6452,7 +6476,7 @@
   "spectacle": {
     "description": "Screenshot capture utility",
     "name": "spectacle",
-    "project_path": "kdeworkspace/spectacle",
+    "project_path": "workspace/spectacle",
     "repo_path": "plasma/spectacle"
   },
   "sprinter": {
@@ -7380,7 +7404,7 @@
     "repo_path": "websites/dot-kde-org"
   },
   "websites-download-kde-org": {
-    "description": "MirrorBrain configuration, templates, etc. - download.kde.org",
+    "description": "MirrorBits templates, etc. for download.kde.org",
     "name": "websites-download-kde-org",
     "project_path": "websites/download-kde-org",
     "repo_path": "websites/download-kde-org"
@@ -7517,6 +7541,12 @@
     "project_path": "websites/hugo-bootstrap",
     "repo_path": "websites/hugo-bootstrap"
   },
+  "websites-hugo-gettext": {
+    "description": "Hugo integration with Gettext",
+    "name": "websites-hugo-gettext",
+    "project_path": "websites/hugo-gettext",
+    "repo_path": "websites/hugo-gettext"
+  },
   "websites-hugo-i18n": {
     "description": "Tooling to help translate Hugo generated websites with gettext",
     "name": "websites-hugo-i18n",
@@ -7787,6 +7817,120 @@
     "project_path": "websites/lakademy-kde-org",
     "repo_path": "websites/lakademy-kde-org"
   },
+  "websites-libregraphicsmeeting-org-2006": {
+    "description": "Website for Libre Graphics Meeting 2006",
+    "name": "websites-libregraphicsmeeting-org-2006",
+    "project_path": "websites/libregraphicsmeeting-org-2006",
+    "repo_path": "websites/libregraphicsmeeting-org-2006"
+  },
+  "websites-libregraphicsmeeting-org-2007": {
+    "description": "Website for Libre Graphics Meeting 2007",
+    "name": "websites-libregraphicsmeeting-org-2007",
+    "project_path": "websites/libregraphicsmeeting-org-2007",
+    "repo_path": "websites/libregraphicsmeeting-org-2007"
+  },
+  "websites-libregraphicsmeeting-org-2008": {
+    "description": "Website for Libre Graphics Meeting 2008",
+    "name": "websites-libregraphicsmeeting-org-2008",
+    "project_path": "websites/libregraphicsmeeting-org-2008",
+    "repo_path": "websites/libregraphicsmeeting-org-2008"
+  },
+  "websites-libregraphicsmeeting-org-2009": {
+    "description": "Website for Libre Graphics Meeting 2009",
+    "name": "websites-libregraphicsmeeting-org-2009",
+    "project_path": "websites/libregraphicsmeeting-org-2009",
+    "repo_path": "websites/libregraphicsmeeting-org-2009"
+  },
+  "websites-libregraphicsmeeting-org-2010": {
+    "description": "Website for Libre Graphics Meeting 2010",
+    "name": "websites-libregraphicsmeeting-org-2010",
+    "project_path": "websites/libregraphicsmeeting-org-2010",
+    "repo_path": "websites/libregraphicsmeeting-org-2010"
+  },
+  "websites-libregraphicsmeeting-org-2011": {
+    "description": "Website for Libre Graphics Meeting 2011",
+    "name": "websites-libregraphicsmeeting-org-2011",
+    "project_path": "websites/libregraphicsmeeting-org-2011",
+    "repo_path": "websites/libregraphicsmeeting-org-2011"
+  },
+  "websites-libregraphicsmeeting-org-2012": {
+    "description": "Website for Libre Graphics Meeting 2012",
+    "name": "websites-libregraphicsmeeting-org-2012",
+    "project_path": "websites/libregraphicsmeeting-org-2012",
+    "repo_path": "websites/libregraphicsmeeting-org-2012"
+  },
+  "websites-libregraphicsmeeting-org-2013": {
+    "description": "Website for Libre Graphics Meeting 2013",
+    "name": "websites-libregraphicsmeeting-org-2013",
+    "project_path": "websites/libregraphicsmeeting-org-2013",
+    "repo_path": "websites/libregraphicsmeeting-org-2013"
+  },
+  "websites-libregraphicsmeeting-org-2014": {
+    "description": "Website for Libre Graphics Meeting 2014",
+    "name": "websites-libregraphicsmeeting-org-2014",
+    "project_path": "websites/libregraphicsmeeting-org-2014",
+    "repo_path": "websites/libregraphicsmeeting-org-2014"
+  },
+  "websites-libregraphicsmeeting-org-2015": {
+    "description": "Website for Libre Graphics Meeting 2015",
+    "name": "websites-libregraphicsmeeting-org-2015",
+    "project_path": "websites/libregraphicsmeeting-org-2015",
+    "repo_path": "websites/libregraphicsmeeting-org-2015"
+  },
+  "websites-libregraphicsmeeting-org-2016": {
+    "description": "Website for Libre Graphics Meeting 2016",
+    "name": "websites-libregraphicsmeeting-org-2016",
+    "project_path": "websites/libregraphicsmeeting-org-2016",
+    "repo_path": "websites/libregraphicsmeeting-org-2016"
+  },
+  "websites-libregraphicsmeeting-org-2017": {
+    "description": "Website for Libre Graphics Meeting 2017",
+    "name": "websites-libregraphicsmeeting-org-2017",
+    "project_path": "websites/libregraphicsmeeting-org-2017",
+    "repo_path": "websites/libregraphicsmeeting-org-2017"
+  },
+  "websites-libregraphicsmeeting-org-2018": {
+    "description": "Website for Libre Graphics Meeting 2018",
+    "name": "websites-libregraphicsmeeting-org-2018",
+    "project_path": "websites/libregraphicsmeeting-org-2018",
+    "repo_path": "websites/libregraphicsmeeting-org-2018"
+  },
+  "websites-libregraphicsmeeting-org-2019": {
+    "description": "Website for Libre Graphics Meeting 2019",
+    "name": "websites-libregraphicsmeeting-org-2019",
+    "project_path": "websites/libregraphicsmeeting-org-2019",
+    "repo_path": "websites/libregraphicsmeeting-org-2019"
+  },
+  "websites-libregraphicsmeeting-org-2020": {
+    "description": "Website for Libre Graphics Meeting 2020",
+    "name": "websites-libregraphicsmeeting-org-2020",
+    "project_path": "websites/libregraphicsmeeting-org-2020",
+    "repo_path": "websites/libregraphicsmeeting-org-2020"
+  },
+  "websites-libregraphicsmeeting-org-2021": {
+    "description": "Website for Libre Graphics Meeting 2021",
+    "name": "websites-libregraphicsmeeting-org-2021",
+    "project_path": "websites/libregraphicsmeeting-org-2021",
+    "repo_path": "websites/libregraphicsmeeting-org-2021"
+  },
+  "websites-libregraphicsmeeting-org-2024": {
+    "description": "Website for Libre Graphics Meeting 2024",
+    "name": "websites-libregraphicsmeeting-org-2024",
+    "project_path": "websites/libregraphicsmeeting-org-2024",
+    "repo_path": "websites/libregraphicsmeeting-org-2024"
+  },
+  "websites-libregraphicsmeeting-org-2025": {
+    "description": "Website for Libre Graphics Meeting 2025",
+    "name": "websites-libregraphicsmeeting-org-2025",
+    "project_path": "websites/libregraphicsmeeting-org-2025",
+    "repo_path": "websites/libregraphicsmeeting-org-2025"
+  },
+  "websites-libregraphicsmeeting-org-2026": {
+    "description": "Website for Libre Graphics Meeting 2026",
+    "name": "websites-libregraphicsmeeting-org-2026",
+    "project_path": "websites/libregraphicsmeeting-org-2026",
+    "repo_path": "websites/libregraphicsmeeting-org-2026"
+  },
   "websites-lists-kde-org": {
     "description": "Necessary code to redirect from lists.kde.org to appropriate mail archives",
     "name": "websites-lists-kde-org",
diff --git a/pkgs/kde/plasma/systemsettings/default.nix b/pkgs/kde/plasma/systemsettings/default.nix
index 0773a7f7d428..c1de17e7322c 100644
--- a/pkgs/kde/plasma/systemsettings/default.nix
+++ b/pkgs/kde/plasma/systemsettings/default.nix
@@ -1,11 +1,7 @@
 {
   mkKdeDerivation,
-  kauth,
 }:
 mkKdeDerivation {
   pname = "systemsettings";
-
-  extraBuildInputs = [ kauth ];
-
   meta.mainProgram = "systemsettings";
 }
