From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] kiwix: move to by-name
Date: Sat, 31 Jan 2026 21:26:46 +0000
Message-ID: <485734.patch.8b8533f7c27f@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/8b8533f7c27ff13e036d1b8ded7bed61523d3b67
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kiwix/default.nix      | 60 -------------------
 .../misc/kiwix/remove-Werror.patch            | 12 ----
 pkgs/by-name/ki/kiwix/package.nix             | 55 +++++++++++++++++
 pkgs/by-name/ki/kiwix/remove-Werror.patch     | 12 ++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 67 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/applications/misc/kiwix/default.nix
 delete mode 100644 pkgs/applications/misc/kiwix/remove-Werror.patch
 create mode 100644 pkgs/by-name/ki/kiwix/package.nix
 create mode 100644 pkgs/by-name/ki/kiwix/remove-Werror.patch

diff --git a/pkgs/applications/misc/kiwix/default.nix b/pkgs/applications/misc/kiwix/default.nix
deleted file mode 100644
index 73e4fef2f132..000000000000
--- a/pkgs/applications/misc/kiwix/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix-update-script,
-  libkiwix,
-  pkg-config,
-  qmake,
-  qtbase,
-  qtwebengine,
-  qtsvg,
-  qtimageformats,
-  wrapQtAppsHook,
-  aria2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kiwix";
-  version = "2.4.1";
-
-  src = fetchFromGitHub {
-    owner = "kiwix";
-    repo = "kiwix-desktop";
-    rev = version;
-    hash = "sha256-B3RcYr/b8pZTJV35BWuqmWbq+C2WkkcwBR0oNaUXPRw=";
-  };
-
-  patches = [
-    ./remove-Werror.patch
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libkiwix
-    qtbase
-    qtwebengine
-    qtsvg
-    qtimageformats
-  ];
-
-  qtWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ aria2 ]}"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Offline reader for Web content";
-    mainProgram = "kiwix-desktop";
-    homepage = "https://kiwix.org";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ greg ];
-  };
-}
diff --git a/pkgs/applications/misc/kiwix/remove-Werror.patch b/pkgs/applications/misc/kiwix/remove-Werror.patch
deleted file mode 100644
index da035478b99f..000000000000
--- a/pkgs/applications/misc/kiwix/remove-Werror.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/kiwix-desktop.pro b/kiwix-desktop.pro
-index c1f4f93..bf10828 100644
---- a/kiwix-desktop.pro
-+++ b/kiwix-desktop.pro
-@@ -27,7 +27,6 @@ QMAKE_CXXFLAGS += -std=c++17
- QMAKE_LFLAGS +=  -std=c++17
- 
- !win32 {
--    QMAKE_CXXFLAGS += -Werror
-     equals(QT_MAJOR_VERSION, 6):equals(QT_MINOR_VERSION, 6) {
-         # Fail the build on errors, except for 'template-id-cdtor' due to a problem with Qt headers.
-         # This can be removed when the Ubuntu package is fixed.
diff --git a/pkgs/by-name/ki/kiwix/package.nix b/pkgs/by-name/ki/kiwix/package.nix
new file mode 100644
index 000000000000..4f533852df27
--- /dev/null
+++ b/pkgs/by-name/ki/kiwix/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  libkiwix,
+  pkg-config,
+  qt6,
+  aria2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kiwix";
+  version = "2.4.1";
+
+  src = fetchFromGitHub {
+    owner = "kiwix";
+    repo = "kiwix-desktop";
+    rev = version;
+    hash = "sha256-B3RcYr/b8pZTJV35BWuqmWbq+C2WkkcwBR0oNaUXPRw=";
+  };
+
+  patches = [
+    ./remove-Werror.patch
+  ];
+
+  nativeBuildInputs = [
+    qt6.qmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libkiwix
+    qt6.qtbase
+    qt6.qtwebengine
+    qt6.qtsvg
+    qt6.qtimageformats
+  ];
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ aria2 ]}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Offline reader for Web content";
+    mainProgram = "kiwix-desktop";
+    homepage = "https://kiwix.org";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ greg ];
+  };
+}
diff --git a/pkgs/by-name/ki/kiwix/remove-Werror.patch b/pkgs/by-name/ki/kiwix/remove-Werror.patch
new file mode 100644
index 000000000000..da035478b99f
--- /dev/null
+++ b/pkgs/by-name/ki/kiwix/remove-Werror.patch
@@ -0,0 +1,12 @@
+diff --git a/kiwix-desktop.pro b/kiwix-desktop.pro
+index c1f4f93..bf10828 100644
+--- a/kiwix-desktop.pro
++++ b/kiwix-desktop.pro
+@@ -27,7 +27,6 @@ QMAKE_CXXFLAGS += -std=c++17
+ QMAKE_LFLAGS +=  -std=c++17
+ 
+ !win32 {
+-    QMAKE_CXXFLAGS += -Werror
+     equals(QT_MAJOR_VERSION, 6):equals(QT_MINOR_VERSION, 6) {
+         # Fail the build on errors, except for 'template-id-cdtor' due to a problem with Qt headers.
+         # This can be removed when the Ubuntu package is fixed.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c427377f8b1a..c7317bc0497d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10289,8 +10289,6 @@ with pkgs;
 
   k4dirstat = libsForQt5.callPackage ../applications/misc/k4dirstat { };
 
-  kiwix = qt6Packages.callPackage ../applications/misc/kiwix { };
-
   klayout = libsForQt5.callPackage ../applications/misc/klayout { };
 
   kotatogram-desktop =
