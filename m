From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaidan: fix compatibility with qt 6.10
Date: Thu, 04 Dec 2025 10:26:33 +0000
Message-ID: <467799.patch.1a3aa60acb60@nixpkgs.nixlore.dev>
In-Reply-To: <467799@nixpkgs.nixlore.dev>
References: <467799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467799/commits/1a3aa60acb60dc9cc415da2d0ddd67fa402c989c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66442e912dbc9d21505e3a94228e22a174371f76)
---
 .../0001-Fix-compatibility-with-qt-6.10.patch | 29 +++++++++++++++++++
 pkgs/by-name/ka/kaidan/package.nix            |  4 +++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ka/kaidan/0001-Fix-compatibility-with-qt-6.10.patch

diff --git a/pkgs/by-name/ka/kaidan/0001-Fix-compatibility-with-qt-6.10.patch b/pkgs/by-name/ka/kaidan/0001-Fix-compatibility-with-qt-6.10.patch
new file mode 100644
index 000000000000..fcba1034944a
--- /dev/null
+++ b/pkgs/by-name/ka/kaidan/0001-Fix-compatibility-with-qt-6.10.patch
@@ -0,0 +1,29 @@
+From df4f62ed4c4e54d528950f9204623ec3054d3ff9 Mon Sep 17 00:00:00 2001
+From: eljamm <fedi.jamoussi@protonmail.ch>
+Date: Thu, 4 Dec 2025 10:29:49 +0100
+Subject: [PATCH] Fix compatibility with qt 6.10
+
+See: https://doc.qt.io/qt-6/whatsnew610.html#build-system-changes
+From: https://invent.kde.org/network/kaidan/-/commit/26942b401070
+---
+ CMakeLists.txt | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 027530bc..ee57c6f6 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -59,6 +59,10 @@ if (NOT ANDROID)
+    find_package(KF6WindowSystem ${KF_MIN_VERSION} CONFIG REQUIRED)
+ endif()
+ 
++if(Qt6Gui_VERSION VERSION_GREATER_EQUAL "6.10.0" AND NOT WIN32 AND NOT APPLE)
++    find_package(Qt6GuiPrivate ${QT_MIN_VERSION} REQUIRED NO_MODULE)
++endif()
++
+ find_package(KF6KirigamiAddons 1.4.0 REQUIRED)
+ find_package(QXmppQt6 1.11.0 REQUIRED COMPONENTS Omemo)
+ 
+-- 
+2.50.1
+
diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index c75693ecf0f6..cb0d015906a7 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-4+jW3fuUi1OpwbcGccxvrPro/fiW9yBOlhc2KUbUExc=";
   };
 
+  patches = [
+    ./0001-Fix-compatibility-with-qt-6.10.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
