From: "MatthieuGomes" <matthieu.gomes@ensea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kwrite: adding kwrite program
Date: Tue, 26 May 2026 18:30:44 +0000
Message-ID: <524536.patch.dae52c121976@nixpkgs.nixlore.dev>
In-Reply-To: <524536@nixpkgs.nixlore.dev>
References: <524536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524536/commits/dae52c121976794875cc065563cec2d1727bc971
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/default.nix            |  1 +
 pkgs/kde/gear/kwrite/default.nix     |  5 +++++
 pkgs/kde/generated/dependencies.json | 11 +++++++++++
 pkgs/kde/generated/licenses.json     |  9 ++++++++-
 pkgs/kde/generated/projects.json     |  6 ++++++
 pkgs/kde/generated/sources/gear.json |  5 +++++
 6 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/kde/gear/kwrite/default.nix

diff --git a/pkgs/kde/gear/default.nix b/pkgs/kde/gear/default.nix
index 9299ba2eb66e..95587e1347b8 100644
--- a/pkgs/kde/gear/default.nix
+++ b/pkgs/kde/gear/default.nix
@@ -196,6 +196,7 @@
   kweather = callPackage ./kweather { };
   kweathercore = callPackage ./kweathercore { };
   kwordquiz = callPackage ./kwordquiz { };
+  kwrite = callPackage ./kwrite { };
   libgravatar = callPackage ./libgravatar { };
   libkcddb = callPackage ./libkcddb { };
   libkdcraw = callPackage ./libkdcraw { };
diff --git a/pkgs/kde/gear/kwrite/default.nix b/pkgs/kde/gear/kwrite/default.nix
new file mode 100644
index 000000000000..e46014b1b164
--- /dev/null
+++ b/pkgs/kde/gear/kwrite/default.nix
@@ -0,0 +1,5 @@
+{ mkKdeDerivation }:
+mkKdeDerivation {
+  pname = "kwrite";
+  postUnpack = ''sed -i -z 's/# [a-zA-Z &\(\)]*\necm_optional_add_subdirectory(kate)\n*//' $(ls -d */ | grep kate)apps/CMakeLists.txt'';
+}
diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index 95c6cd1002fa..1045824e41b5 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -4482,6 +4482,17 @@
       "knewstuff",
       "libkeduvocdocument"
     ],
+    "kwrite": [
+      "breeze-icons",
+      "extra-cmake-modules",
+      "kdoctools",
+      "ki18n",
+      "kiconthemes",
+      "knewstuff",
+      "ktexteditor",
+      "kuserfeedback",
+      "qtkeychain"
+    ],
     "kwrited": [
       "extra-cmake-modules",
       "kcoreaddons",
diff --git a/pkgs/kde/generated/licenses.json b/pkgs/kde/generated/licenses.json
index 12e03ba44697..c918f5caf87a 100644
--- a/pkgs/kde/generated/licenses.json
+++ b/pkgs/kde/generated/licenses.json
@@ -2240,6 +2240,13 @@
     "GPL-3.0-or-later",
     "LGPL-2.0-or-later"
   ],
+  "kwrite": [
+    "CC0-1.0",
+    "GPL-2.0-or-later",
+    "LGPL-2.0-only",
+    "LGPL-2.0-or-later",
+    "MIT"
+  ],
   "kwrited": [
     "CC0-1.0",
     "GPL-2.0-or-later"
@@ -3216,4 +3223,4 @@
     "LicenseRef-KDE-Accepted-GPL",
     "MIT"
   ]
-}
+}
\ No newline at end of file
diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index 2c7c29ac958c..3fa241039132 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -4475,6 +4475,12 @@
     "project_path": "kdeedu/kwordquiz",
     "repo_path": "education/kwordquiz"
   },
+  "kwrite": {
+    "description": "Basic text editor",
+    "name": "kwrite",
+    "project_path": "applications/kwrite",
+    "repo_path": "utilities/kate"
+  },
   "kwrited": {
     "description": "Listen to traditional system notifications",
     "name": "kwrited",
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index a99cfaa64e36..b779d688fecd 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -979,6 +979,11 @@
     "url": "mirror://kde/stable/release-service/26.04.1/src/kwordquiz-26.04.1.tar.xz",
     "hash": "sha256-4OgCp4rF9BDTwWzc1PL9284mtAxuK5UlqjJKHnqkXck="
   },
+  "kwrite": {
+    "version": "26.04.1",
+    "url": "mirror://kde/stable/release-service/26.04.1/src/kate-26.04.1.tar.xz",
+    "hash": "sha256-dMzh3H9Iim4fCkQSq+W8Qu20UGtBjC+UC37RElgCIZg="
+  },
   "libgravatar": {
     "version": "26.04.1",
     "url": "mirror://kde/stable/release-service/26.04.1/src/libgravatar-26.04.1.tar.xz",
