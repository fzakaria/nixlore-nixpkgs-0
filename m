From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ayatana-indicator-display: Fix for cppcheck 2.21.0
Date: Tue, 09 Jun 2026 13:48:27 +0000
Message-ID: <529946.patch.e42a1fcc6ce1@nixpkgs.nixlore.dev>
In-Reply-To: <529946@nixpkgs.nixlore.dev>
References: <529946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529946/commits/e42a1fcc6ce14e76e13d4aef3d082e5f67003bd5
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ay/ayatana-indicator-display/package.nix  |  8 +++
 ...cpp-Mark-create_phone_menu-as-static.patch | 26 ++++++++++
 ...und-undefined-function-like-macro-fo.patch | 49 +++++++++++++++++++
 ...-cppcheck-warning-has-no-initializer.patch | 30 ++++++++++++
 4 files changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/ay/ayatana-indicator-display/patches/0001-service.cpp-Mark-create_phone_menu-as-static.patch
 create mode 100644 pkgs/by-name/ay/ayatana-indicator-display/patches/0002-cppcheck-Workaround-undefined-function-like-macro-fo.patch
 create mode 100644 pkgs/by-name/ay/ayatana-indicator-display/patches/0003-Fix-cppcheck-warning-has-no-initializer.patch

diff --git a/pkgs/by-name/ay/ayatana-indicator-display/package.nix b/pkgs/by-name/ay/ayatana-indicator-display/package.nix
index c13451700809..cb5970285cd3 100644
--- a/pkgs/by-name/ay/ayatana-indicator-display/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-display/package.nix
@@ -39,6 +39,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rsZjEfAiz1HC5XMjPume1Y6miNAv1kmPFP4J/+NKlsA=";
   };
 
+  patches = [
+    # This should be dropped once the issue is fixed upstream.
+    # https://github.com/AyatanaIndicators/ayatana-indicator-display/pull/108
+    ./patches/0001-service.cpp-Mark-create_phone_menu-as-static.patch
+    ./patches/0002-cppcheck-Workaround-undefined-function-like-macro-fo.patch
+    ./patches/0003-Fix-cppcheck-warning-has-no-initializer.patch
+  ];
+
   postPatch = ''
     # Replace systemd prefix in pkg-config query, use GNUInstallDirs location for /etc
     substituteInPlace data/CMakeLists.txt \
diff --git a/pkgs/by-name/ay/ayatana-indicator-display/patches/0001-service.cpp-Mark-create_phone_menu-as-static.patch b/pkgs/by-name/ay/ayatana-indicator-display/patches/0001-service.cpp-Mark-create_phone_menu-as-static.patch
new file mode 100644
index 000000000000..3c460a90236a
--- /dev/null
+++ b/pkgs/by-name/ay/ayatana-indicator-display/patches/0001-service.cpp-Mark-create_phone_menu-as-static.patch
@@ -0,0 +1,26 @@
+From 5a1ce0ea5fd630efc7d85d681dacb562c356c3a3 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Jeremy=20B=C3=ADcha?= <jbicha@ubuntu.com>
+Date: Sun, 29 Mar 2026 21:49:07 -0700
+Subject: [PATCH 1/3] service.cpp: Mark create_phone_menu as static
+
+to satisfy cppcheck
+---
+ src/service.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/service.cpp b/src/service.cpp
+index d6b4ed7..ced370c 100644
+--- a/src/service.cpp
++++ b/src/service.cpp
+@@ -1058,7 +1058,7 @@ private:
+     static_cast<Impl*>(gself)->update_phone_header();
+   }
+ 
+-  GMenuModel* create_phone_menu()
++  static GMenuModel* create_phone_menu()
+   {
+     GMenu* menu;
+     GMenu* section;
+-- 
+2.43.0
+
diff --git a/pkgs/by-name/ay/ayatana-indicator-display/patches/0002-cppcheck-Workaround-undefined-function-like-macro-fo.patch b/pkgs/by-name/ay/ayatana-indicator-display/patches/0002-cppcheck-Workaround-undefined-function-like-macro-fo.patch
new file mode 100644
index 000000000000..8626f610b2d5
--- /dev/null
+++ b/pkgs/by-name/ay/ayatana-indicator-display/patches/0002-cppcheck-Workaround-undefined-function-like-macro-fo.patch
@@ -0,0 +1,49 @@
+From 3f30df763c2b0ac84b1c754faaedc69107539508 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Jeremy=20B=C3=ADcha?= <jbicha@ubuntu.com>
+Date: Sun, 29 Mar 2026 17:02:56 -0700
+Subject: [PATCH 2/3] cppcheck: Workaround undefined function-like macro for
+ GLIB_CHECK_VERSION
+
+Copy a snippet from gtk.cfg.
+
+I didn't include gtk.cfg directly because its config triggers
+additional failures, so only copy the one line that we need
+
+https://github.com/danmar/cppcheck/commit/8c762adcdd9e
+
+https://bugs.debian.org/1125642
+
+Closes: #106
+---
+ tests/CMakeLists.txt | 2 +-
+ tests/ayatana.cfg    | 5 +++++
+ 2 files changed, 6 insertions(+), 1 deletion(-)
+ create mode 100644 tests/ayatana.cfg
+
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index bdc074f..97d6be0 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -28,7 +28,7 @@ endif()
+ 
+ add_compile_options(${CXX_WARNING_ARGS})
+ 
+-add_test(cppcheck cppcheck --enable=all -USCHEMA_DIR --check-level=exhaustive --error-exitcode=2 --inline-suppr --library=qt -I${CMAKE_SOURCE_DIR} -i${CMAKE_SOURCE_DIR}/tests/utils/qmain.cpp -i${CMAKE_SOURCE_DIR}/tests/gmock ${CMAKE_SOURCE_DIR}/src ${CMAKE_SOURCE_DIR}/tests --suppress=missingIncludeSystem --suppress=uninitDerivedMemberVar --suppress=unmatchedSuppression --suppress=constParameter --suppress=constParameterCallback --suppress=unusedFunction --suppress=uselessOverride)
++add_test(cppcheck cppcheck --enable=all -USCHEMA_DIR --check-level=exhaustive --error-exitcode=2 --inline-suppr --library=qt --library=${CMAKE_SOURCE_DIR}/tests/ayatana.cfg -I${CMAKE_SOURCE_DIR} -i${CMAKE_SOURCE_DIR}/tests/utils/qmain.cpp -i${CMAKE_SOURCE_DIR}/tests/gmock ${CMAKE_SOURCE_DIR}/src ${CMAKE_SOURCE_DIR}/tests --suppress=missingIncludeSystem --suppress=uninitDerivedMemberVar --suppress=unmatchedSuppression --suppress=constParameter --suppress=constParameterCallback --suppress=unusedFunction --suppress=uselessOverride)
+ 
+ add_subdirectory (unit)
+ 
+diff --git a/tests/ayatana.cfg b/tests/ayatana.cfg
+new file mode 100644
+index 0000000..035020a
+--- /dev/null
++++ b/tests/ayatana.cfg
+@@ -0,0 +1,5 @@
++<?xml version="1.0"?>
++<def format="2">
++  <!-- cppcheck override copied from gtk.cfg -->
++  <define name="GLIB_CHECK_VERSION(major, minor, micro)" value="1"/>
++</def>
+-- 
+2.43.0
+
diff --git a/pkgs/by-name/ay/ayatana-indicator-display/patches/0003-Fix-cppcheck-warning-has-no-initializer.patch b/pkgs/by-name/ay/ayatana-indicator-display/patches/0003-Fix-cppcheck-warning-has-no-initializer.patch
new file mode 100644
index 000000000000..918bc200a5ed
--- /dev/null
+++ b/pkgs/by-name/ay/ayatana-indicator-display/patches/0003-Fix-cppcheck-warning-has-no-initializer.patch
@@ -0,0 +1,30 @@
+From 172bf8a7d8e232d31a85ef61d21ee54b6c2eab7c Mon Sep 17 00:00:00 2001
+From: fliiiix <hi@l33t.name>
+Date: Tue, 9 Jun 2026 15:33:29 +0200
+Subject: [PATCH 3/3] Fix cppcheck warning has no initializer
+
+cppcheck 2.21.0
+---
+ src/service.cpp | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/src/service.cpp b/src/service.cpp
+index ced370c..251df5b 100644
+--- a/src/service.cpp
++++ b/src/service.cpp
+@@ -50,9 +50,9 @@ extern "C"
+ 
+     typedef struct
+     {
+-       guint nTempLow;
+-       guint nTempHigh;
+-       const gchar *sName;
++       guint nTempLow{};
++       guint nTempHigh{};
++       const gchar *sName = nullptr;
+     } TempProfile;
+ 
+     TempProfile m_lTempProfiles[] =
+-- 
+2.43.0
+
