From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notes: fix build with qt 6.10
Date: Mon, 03 Nov 2025 18:07:29 +0000
Message-ID: <458176.patch.c339ffe8e8f9@nixpkgs.nixlore.dev>
In-Reply-To: <458176@nixpkgs.nixlore.dev>
References: <458176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458176/commits/c339ffe8e8f92905fa6de514e39a0709bb666a89
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/no/notes/package.nix     |  5 +++++
 pkgs/by-name/no/notes/qt610-fix.patch | 16 ++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/no/notes/qt610-fix.patch

diff --git a/pkgs/by-name/no/notes/package.nix b/pkgs/by-name/no/notes/package.nix
index f12ac0631b4b..d81d379e95f9 100644
--- a/pkgs/by-name/no/notes/package.nix
+++ b/pkgs/by-name/no/notes/package.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # Based on https://github.com/nuttyartist/notes/pull/758 which doesn't apply cleanly
+    ./qt610-fix.patch
+  ];
+
   cmakeFlags = [ "-DUPDATE_CHECKER=OFF" ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/no/notes/qt610-fix.patch b/pkgs/by-name/no/notes/qt610-fix.patch
new file mode 100644
index 000000000000..be466fbc41ee
--- /dev/null
+++ b/pkgs/by-name/no/notes/qt610-fix.patch
@@ -0,0 +1,16 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4380d39..1051cc5 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -74,6 +74,11 @@ if(USE_QT_VERSION STREQUAL "")
+     endif()
+   endif()
+ 
++  # https://doc.qt.io/qt-6/whatsnew610.html#build-system-changes
++  if(QT_VERSION VERSION_GREATER_EQUAL 6.10)
++    list(APPEND QT_COMPONENTS CorePrivate GuiPrivate WidgetsPrivate)
++  endif()
++
+   find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS ${QT_COMPONENTS})
+ else()
+   if(NOT USE_QT_VERSION STREQUAL "5" AND NOT USE_QT_VERSION STREQUAL "6")
