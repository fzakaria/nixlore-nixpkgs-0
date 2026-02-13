From: "dbeley" <6568955+dbeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _7zz: 25.01 -> 26.00
Date: Fri, 13 Feb 2026 10:14:56 +0000
Message-ID: <490065.patch.d48b61431c0d@nixpkgs.nixlore.dev>
In-Reply-To: <490065@nixpkgs.nixlore.dev>
References: <490065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490065/commits/d48b61431c0d6cab1153bc47e5d4fe62a50aa98f
X-GitHub-Login: dbeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../_7/_7zz/fix-cross-mingw-build.patch       | 128 ++++--------------
 pkgs/by-name/_7/_7zz/package.nix              |  15 +-
 pkgs/by-name/_7/_7zz/update.sh                |  15 --
 3 files changed, 36 insertions(+), 122 deletions(-)
 delete mode 100755 pkgs/by-name/_7/_7zz/update.sh

diff --git a/pkgs/by-name/_7/_7zz/fix-cross-mingw-build.patch b/pkgs/by-name/_7/_7zz/fix-cross-mingw-build.patch
index 4d77b1bb1024..7f3a20b0b9d5 100644
--- a/pkgs/by-name/_7/_7zz/fix-cross-mingw-build.patch
+++ b/pkgs/by-name/_7/_7zz/fix-cross-mingw-build.patch
@@ -1,27 +1,6 @@
---- a/C/7zip_gcc_c.mak
-+++ b/C/7zip_gcc_c.mak
-@@ -106,7 +106,7 @@
- endif
- 
- 
--LIB2 = -lOle32 -loleaut32 -luuid -ladvapi32 -lUser32 -lShell32
-+LIB2 = -lole32 -loleaut32 -luuid -ladvapi32 -luser32 -lshell32
- 
- CFLAGS_EXTRA = -DUNICODE -D_UNICODE
- # -Wno-delete-non-virtual-dtor
---- a/C/7zVersion.rc
-+++ b/C/7zVersion.rc
-@@ -5,7 +5,7 @@
- #define MY_VFT_APP  0x00000001L
- #define MY_VFT_DLL  0x00000002L
- 
--// #include <WinVer.h>
-+// #include <winver.h>
- 
- #ifndef MY_VERSION
- #include "7zVersion.h"
---- a/C/Util/7zipInstall/resource.rc
-+++ b/C/Util/7zipInstall/resource.rc
+diff -Naur test-patch-orig/C/Util/7zipInstall/resource.rc test-patch/C/Util/7zipInstall/resource.rc
+--- test-patch-orig/C/Util/7zipInstall/resource.rc	2026-02-13 10:56:35.641911991 +0100
++++ test-patch/C/Util/7zipInstall/resource.rc	2026-02-13 10:56:37.940846112 +0100
 @@ -1,7 +1,7 @@
  #include <windows.h>
  // #include <winnt.h>
@@ -31,21 +10,9 @@
  
  #define USE_COPYRIGHT_CR
  #include "../../7zVersion.rc"
---- a/C/Util/7zipInstall/resource.rc.rej
-+++ b/C/Util/7zipInstall/resource.rc.rej
-@@ -0,0 +1,10 @@
-+--- C/Util/7zipInstall/resource.rc
-++++ C/Util/7zipInstall/resource.rc
-+@@ -1,6 +1,6 @@
-+ #include <winnt.h>
-+ #include <WinUser.h>
-+-#include <CommCtrl.h>
-++#include <commctrl.h>
-+ 
-+ #define USE_COPYRIGHT_CR
-+ #include "../../7zVersion.rc"
---- a/C/Util/7zipUninstall/resource.rc
-+++ b/C/Util/7zipUninstall/resource.rc
+diff -Naur test-patch-orig/C/Util/7zipUninstall/resource.rc test-patch/C/Util/7zipUninstall/resource.rc
+--- test-patch-orig/C/Util/7zipUninstall/resource.rc	2026-02-13 10:56:35.642411594 +0100
++++ test-patch/C/Util/7zipUninstall/resource.rc	2026-02-13 10:56:37.940994503 +0100
 @@ -1,7 +1,7 @@
  #include <windows.h>
  // #include <winnt.h>
@@ -55,45 +22,9 @@
  
  #define USE_COPYRIGHT_CR
  #include "../../7zVersion.rc"
---- a/C/Util/7zipUninstall/resource.rc.rej
-+++ b/C/Util/7zipUninstall/resource.rc.rej
-@@ -0,0 +1,10 @@
-+--- C/Util/7zipUninstall/resource.rc
-++++ C/Util/7zipUninstall/resource.rc
-+@@ -1,6 +1,6 @@
-+ #include <winnt.h>
-+ #include <WinUser.h>
-+-#include <CommCtrl.h>
-++#include <commctrl.h>
-+ 
-+ #define USE_COPYRIGHT_CR
-+ #include "../../7zVersion.rc"
---- a/CPP/7zip/7zip_gcc.mak
-+++ b/CPP/7zip/7zip_gcc.mak
-@@ -142,8 +142,8 @@
- DEL_OBJ_EXE = -$(RM) $(O)\*.o $(O)\$(PROG).exe $(O)\$(PROG).dll
- endif
- 
--LIB2_GUI = -lOle32 -lGdi32 -lComctl32 -lComdlg32 -lShell32 $(LIB_HTMLHELP)
--LIB2 = -loleaut32 -luuid -ladvapi32 -lUser32 $(LIB2_GUI)
-+LIB2_GUI = -lole32 -lgdi32 -lcomctl32 -lcomdlg32 -lshell32 $(LIB_HTMLHELP)
-+LIB2 = -loleaut32 -luuid -ladvapi32 -luser32 $(LIB2_GUI)
- 
- # v24.00: -DUNICODE and -D_UNICODE are defined in precompilation header files
- # CXXFLAGS_EXTRA = -DUNICODE -D_UNICODE
---- a/CPP/7zip/Crypto/RandGen.cpp
-+++ b/CPP/7zip/Crypto/RandGen.cpp
-@@ -19,7 +19,7 @@
- 
- #ifdef USE_STATIC_RtlGenRandom
- 
--// #include <NTSecAPI.h>
-+// #include <ntsecapi.h>
- 
- EXTERN_C_BEGIN
- #ifndef RtlGenRandom
---- a/CPP/7zip/GuiCommon.rc
-+++ b/CPP/7zip/GuiCommon.rc
+diff -Naur test-patch-orig/CPP/7zip/GuiCommon.rc test-patch/CPP/7zip/GuiCommon.rc
+--- test-patch-orig/CPP/7zip/GuiCommon.rc	2026-02-13 10:56:35.659762553 +0100
++++ test-patch/CPP/7zip/GuiCommon.rc	2026-02-13 10:56:37.941068290 +0100
 @@ -4,7 +4,7 @@
  // #include <WinUser.h>
  
@@ -103,8 +34,9 @@
  
  
  LANGUAGE LANG_ENGLISH, SUBLANG_ENGLISH_US
---- a/CPP/7zip/UI/FileManager/PanelItemOpen.cpp
-+++ b/CPP/7zip/UI/FileManager/PanelItemOpen.cpp
+diff -Naur test-patch-orig/CPP/7zip/UI/FileManager/PanelItemOpen.cpp test-patch/CPP/7zip/UI/FileManager/PanelItemOpen.cpp
+--- test-patch-orig/CPP/7zip/UI/FileManager/PanelItemOpen.cpp	2026-02-13 10:56:35.668303663 +0100
++++ test-patch/CPP/7zip/UI/FileManager/PanelItemOpen.cpp	2026-02-13 10:56:37.944973625 +0100
 @@ -4,7 +4,7 @@
  
  #include "../../../Common/MyWindows.h"
@@ -114,8 +46,9 @@
  
  #include "../../../Common/IntToString.h"
  
---- a/CPP/7zip/UI/FileManager/SysIconUtils.h
-+++ b/CPP/7zip/UI/FileManager/SysIconUtils.h
+diff -Naur test-patch-orig/CPP/7zip/UI/FileManager/SysIconUtils.h test-patch/CPP/7zip/UI/FileManager/SysIconUtils.h
+--- test-patch-orig/CPP/7zip/UI/FileManager/SysIconUtils.h	2026-02-13 10:56:35.670523698 +0100
++++ test-patch/CPP/7zip/UI/FileManager/SysIconUtils.h	2026-02-13 10:56:37.941136283 +0100
 @@ -5,7 +5,7 @@
  
  #include "../../../Common/MyWindows.h"
@@ -125,8 +58,9 @@
  
  #include "../../../Common/MyString.h"
  
---- a/CPP/Windows/Control/ComboBox.h
-+++ b/CPP/Windows/Control/ComboBox.h
+diff -Naur test-patch-orig/CPP/Windows/Control/ComboBox.h test-patch/CPP/Windows/Control/ComboBox.h
+--- test-patch-orig/CPP/Windows/Control/ComboBox.h	2026-02-13 10:56:35.676322052 +0100
++++ test-patch/CPP/Windows/Control/ComboBox.h	2026-02-13 10:56:37.941211028 +0100
 @@ -5,7 +5,7 @@
  
  #include "../../Common/MyWindows.h"
@@ -136,8 +70,9 @@
  
  #include "../Window.h"
  
---- a/CPP/Windows/Control/ImageList.h
-+++ b/CPP/Windows/Control/ImageList.h
+diff -Naur test-patch-orig/CPP/Windows/Control/ImageList.h test-patch/CPP/Windows/Control/ImageList.h
+--- test-patch-orig/CPP/Windows/Control/ImageList.h	2026-02-13 10:56:35.676476306 +0100
++++ test-patch/CPP/Windows/Control/ImageList.h	2026-02-13 10:56:37.941536358 +0100
 @@ -3,7 +3,7 @@
  #ifndef ZIP7_INC_WINDOWS_CONTROL_IMAGE_LIST_H
  #define ZIP7_INC_WINDOWS_CONTROL_IMAGE_LIST_H
@@ -147,8 +82,9 @@
  
  #include "../Defs.h"
  
---- a/CPP/Windows/Control/ListView.h
-+++ b/CPP/Windows/Control/ListView.h
+diff -Naur test-patch-orig/CPP/Windows/Control/ListView.h test-patch/CPP/Windows/Control/ListView.h
+--- test-patch-orig/CPP/Windows/Control/ListView.h	2026-02-13 10:56:35.676528815 +0100
++++ test-patch/CPP/Windows/Control/ListView.h	2026-02-13 10:56:37.941655415 +0100
 @@ -5,7 +5,7 @@
  
  #include "../../Common/MyWindows.h"
@@ -158,8 +94,9 @@
  
  #include "../Window.h"
  
---- a/CPP/Windows/Control/ProgressBar.h
-+++ b/CPP/Windows/Control/ProgressBar.h
+diff -Naur test-patch-orig/CPP/Windows/Control/ProgressBar.h test-patch/CPP/Windows/Control/ProgressBar.h
+--- test-patch-orig/CPP/Windows/Control/ProgressBar.h	2026-02-13 10:56:35.676556782 +0100
++++ test-patch/CPP/Windows/Control/ProgressBar.h	2026-02-13 10:56:37.941746329 +0100
 @@ -5,7 +5,7 @@
  
  #include "../../Common/MyWindows.h"
@@ -169,14 +106,3 @@
  
  #include "../Window.h"
  
---- a/CPP/Windows/SecurityUtils.h
-+++ b/CPP/Windows/SecurityUtils.h
-@@ -3,7 +3,7 @@
- #ifndef ZIP7_INC_WINDOWS_SECURITY_UTILS_H
- #define ZIP7_INC_WINDOWS_SECURITY_UTILS_H
- 
--#include <NTSecAPI.h>
-+#include <ntsecapi.h>
- 
- #include "Defs.h"
- 
diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
index cc084c3e199b..754c1dd82dd0 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -13,6 +13,9 @@
 
   # For tests
   testers,
+
+  # To auto-update
+  nix-update-script,
 }:
 
 let
@@ -28,14 +31,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "7zz";
-  version = "25.01";
+  version = "26.00";
 
   src = fetchzip {
-    url = "https://7-zip.org/a/7z${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}-src.tar.xz";
+    url = "https://github.com/ip7z/7zip/releases/download/${finalAttrs.version}/7z${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}-src.tar.xz";
     hash =
       {
-        free = "sha256-A1BBdSGepobpguzokL1zpjce5EOl0zqABYciv9zCOac=";
-        unfree = "sha256-Jkj6T4tMols33uyJSOCcVmxh5iBYYCO/rq9dF4NDMko=";
+        free = "sha256-p914FrQPb+h1a+7YIL8ms2YoIfoS1hTCeLLeBF4DjwY=";
+        unfree = "sha256-CIgPhjRSE9A0ABQQx1YTZgO+DNb3BDxRo5xOQmuzBuI=";
       }
       .${if enableUnfree then "unfree" else "free"};
     stripRoot = false;
@@ -48,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  patches = [
+  patches = lib.optionals stdenv.hostPlatform.isMinGW [
     ./fix-cross-mingw-build.patch
   ];
 
@@ -115,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = ./update.sh;
+    updateScript = nix-update-script { };
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
       command = "7zz --help";
diff --git a/pkgs/by-name/_7/_7zz/update.sh b/pkgs/by-name/_7/_7zz/update.sh
deleted file mode 100755
index 1128cedd5491..000000000000
--- a/pkgs/by-name/_7/_7zz/update.sh
+++ /dev/null
@@ -1,15 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=./. -i bash -p curl xq-xml common-updater-scripts
-set -euo pipefail
-
-OLD_VERSION="$(nix-instantiate --eval --json --expr 'let pkgs = import ./. {}; in pkgs._7zz.version' | sed 's/"//g')"
-NEW_VERSION="$(curl -H 'Accept: application/rss+xml' 'https://sourceforge.net/projects/sevenzip/rss?path=/7-Zip' | xq -x "substring((/rss/channel/item[link[contains(., 'src.tar.xz')]])[1]/title, 8, 5)")"
-
-echo "comparing versions $OLD_VERSION => $NEW_VERSION"
-if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
-    echo "Already up to date! Doing nothing"
-    exit 0
-fi
-
-update-source-version _7zz "$NEW_VERSION"
-update-source-version _7zz-rar "$NEW_VERSION" --ignore-same-version
