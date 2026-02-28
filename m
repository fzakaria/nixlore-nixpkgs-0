From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kaidan: 0.14.0 -> 0.15.0
Date: Sat, 28 Feb 2026 06:52:22 +0000
Message-ID: <495112.patch.eca07d325386@nixpkgs.nixlore.dev>
In-Reply-To: <495112@nixpkgs.nixlore.dev>
References: <495112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495112/commits/eca07d325386fad731f6aacb48bf16e73750680a
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Fix-compatibility-with-qt-6.10.patch | 29 -------------------
 pkgs/by-name/ka/kaidan/package.nix            |  8 ++---
 2 files changed, 2 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/ka/kaidan/0001-Fix-compatibility-with-qt-6.10.patch

diff --git a/pkgs/by-name/ka/kaidan/0001-Fix-compatibility-with-qt-6.10.patch b/pkgs/by-name/ka/kaidan/0001-Fix-compatibility-with-qt-6.10.patch
deleted file mode 100644
index fcba1034944a..000000000000
--- a/pkgs/by-name/ka/kaidan/0001-Fix-compatibility-with-qt-6.10.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From df4f62ed4c4e54d528950f9204623ec3054d3ff9 Mon Sep 17 00:00:00 2001
-From: eljamm <fedi.jamoussi@protonmail.ch>
-Date: Thu, 4 Dec 2025 10:29:49 +0100
-Subject: [PATCH] Fix compatibility with qt 6.10
-
-See: https://doc.qt.io/qt-6/whatsnew610.html#build-system-changes
-From: https://invent.kde.org/network/kaidan/-/commit/26942b401070
----
- CMakeLists.txt | 4 ++++
- 1 file changed, 4 insertions(+)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 027530bc..ee57c6f6 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -59,6 +59,10 @@ if (NOT ANDROID)
-    find_package(KF6WindowSystem ${KF_MIN_VERSION} CONFIG REQUIRED)
- endif()
- 
-+if(Qt6Gui_VERSION VERSION_GREATER_EQUAL "6.10.0" AND NOT WIN32 AND NOT APPLE)
-+    find_package(Qt6GuiPrivate ${QT_MIN_VERSION} REQUIRED NO_MODULE)
-+endif()
-+
- find_package(KF6KirigamiAddons 1.4.0 REQUIRED)
- find_package(QXmppQt6 1.11.0 REQUIRED COMPONENTS Omemo)
- 
--- 
-2.50.1
-
diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index ce60330b31a0..291b1b540e52 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -20,20 +20,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaidan";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "network";
     repo = "kaidan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lKJU8GIkubHLYsP7r+TA+1rg+TMGONwjEcys19f62/w=";
+    hash = "sha256-lnckK1EXHsXs0+CX25bo8mGIK36lSgIWqixPfvwQzQM=";
   };
 
-  patches = [
-    ./0001-Fix-compatibility-with-qt-6.10.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     kdePackages.extra-cmake-modules
