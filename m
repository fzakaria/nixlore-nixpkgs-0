From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] _7zz: 25.01 -> 26.00, enable asm
Date: Tue, 10 Feb 2026 20:42:08 +0000
Message-ID: <489204.patch.78a1bf40bfbe@nixpkgs.nixlore.dev>
In-Reply-To: <489204@nixpkgs.nixlore.dev>
References: <489204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489204/commits/78a1bf40bfbe1d99fc1022ca7e30875416d4d83b
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../_7/_7zz/fix-cross-mingw-build.patch       | 182 ------------------
 pkgs/by-name/_7/_7zz/package.nix              |  67 ++++---
 2 files changed, 45 insertions(+), 204 deletions(-)
 delete mode 100644 pkgs/by-name/_7/_7zz/fix-cross-mingw-build.patch

diff --git a/pkgs/by-name/_7/_7zz/fix-cross-mingw-build.patch b/pkgs/by-name/_7/_7zz/fix-cross-mingw-build.patch
deleted file mode 100644
index 4d77b1bb1024..000000000000
--- a/pkgs/by-name/_7/_7zz/fix-cross-mingw-build.patch
+++ /dev/null
@@ -1,182 +0,0 @@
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
-@@ -1,7 +1,7 @@
- #include <windows.h>
- // #include <winnt.h>
- // #include <WinUser.h>
--#include <CommCtrl.h>
-+#include <commctrl.h>
- 
- #define USE_COPYRIGHT_CR
- #include "../../7zVersion.rc"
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
-@@ -1,7 +1,7 @@
- #include <windows.h>
- // #include <winnt.h>
- // #include <WinUser.h>
--#include <CommCtrl.h>
-+#include <commctrl.h>
- 
- #define USE_COPYRIGHT_CR
- #include "../../7zVersion.rc"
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
-@@ -4,7 +4,7 @@
- // #include <WinUser.h>
- 
- // for Windows CE:
--#include <CommCtrl.h>
-+#include <commctrl.h>
- 
- 
- LANGUAGE LANG_ENGLISH, SUBLANG_ENGLISH_US
---- a/CPP/7zip/UI/FileManager/PanelItemOpen.cpp
-+++ b/CPP/7zip/UI/FileManager/PanelItemOpen.cpp
-@@ -4,7 +4,7 @@
- 
- #include "../../../Common/MyWindows.h"
- 
--#include <TlHelp32.h>
-+#include <tlhelp32.h>
- 
- #include "../../../Common/IntToString.h"
- 
---- a/CPP/7zip/UI/FileManager/SysIconUtils.h
-+++ b/CPP/7zip/UI/FileManager/SysIconUtils.h
-@@ -5,7 +5,7 @@
- 
- #include "../../../Common/MyWindows.h"
- 
--#include <CommCtrl.h>
-+#include <commctrl.h>
- 
- #include "../../../Common/MyString.h"
- 
---- a/CPP/Windows/Control/ComboBox.h
-+++ b/CPP/Windows/Control/ComboBox.h
-@@ -5,7 +5,7 @@
- 
- #include "../../Common/MyWindows.h"
- 
--#include <CommCtrl.h>
-+#include <commctrl.h>
- 
- #include "../Window.h"
- 
---- a/CPP/Windows/Control/ImageList.h
-+++ b/CPP/Windows/Control/ImageList.h
-@@ -3,7 +3,7 @@
- #ifndef ZIP7_INC_WINDOWS_CONTROL_IMAGE_LIST_H
- #define ZIP7_INC_WINDOWS_CONTROL_IMAGE_LIST_H
- 
--#include <CommCtrl.h>
-+#include <commctrl.h>
- 
- #include "../Defs.h"
- 
---- a/CPP/Windows/Control/ListView.h
-+++ b/CPP/Windows/Control/ListView.h
-@@ -5,7 +5,7 @@
- 
- #include "../../Common/MyWindows.h"
- 
--#include <CommCtrl.h>
-+#include <commctrl.h>
- 
- #include "../Window.h"
- 
---- a/CPP/Windows/Control/ProgressBar.h
-+++ b/CPP/Windows/Control/ProgressBar.h
-@@ -5,7 +5,7 @@
- 
- #include "../../Common/MyWindows.h"
- 
--#include <CommCtrl.h>
-+#include <commctrl.h>
- 
- #include "../Window.h"
- 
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
index cc084c3e199b..001031ca0fa0 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -3,9 +3,16 @@
   lib,
   fetchzip,
 
-  # Only useful on Linux x86/x86_64, and brings in non‐free Open Watcom
+  # Free MASM-compatible assembler
+  asmc-linux,
+  useAsmc ? !useUasm && stdenv.hostPlatform.isx86 && stdenv.hostPlatform.isLinux,
+
+  # Unfree Open-Watcom licensed assembler
   uasm,
-  useUasm ? false,
+  useUasm ?
+    enableUnfree
+    && stdenv.hostPlatform.isx86
+    && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isWindows),
 
   # RAR code is under non-free unRAR license
   # see the meta.license section below for more details
@@ -16,26 +23,34 @@
 }:
 
 let
-  makefile =
-    {
-      aarch64-darwin = "../../cmpl_mac_arm64.mak";
-      x86_64-darwin = "../../cmpl_mac_x64.mak";
-      aarch64-linux = "../../cmpl_gcc_arm64.mak";
-      i686-linux = "../../cmpl_gcc_x86.mak";
-      x86_64-linux = "../../cmpl_gcc_x64.mak";
-    }
-    .${stdenv.hostPlatform.system} or "../../cmpl_gcc.mak"; # generic build
+  makefile = "../../cmpl_${
+    if stdenv.hostPlatform.isDarwin then
+      "mac"
+    else if stdenv.cc.isClang then
+      "clang"
+    else
+      "gcc"
+  }${
+    if stdenv.hostPlatform.isx86_64 then
+      "_x64"
+    else if stdenv.hostPlatform.isAarch64 then
+      "_arm64"
+    else if stdenv.hostPlatform.isi686 then
+      "_x86"
+    else
+      ""
+  }.mak";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "7zz";
-  version = "25.01";
+  version = "26.00";
 
   src = fetchzip {
     url = "https://7-zip.org/a/7z${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}-src.tar.xz";
     hash =
       {
-        free = "sha256-A1BBdSGepobpguzokL1zpjce5EOl0zqABYciv9zCOac=";
-        unfree = "sha256-Jkj6T4tMols33uyJSOCcVmxh5iBYYCO/rq9dF4NDMko=";
+        free = "sha256-p914FrQPb+h1a+7YIL8ms2YoIfoS1hTCeLLeBF4DjwY=";
+        unfree = "sha256-CIgPhjRSE9A0ABQQx1YTZgO+DNb3BDxRo5xOQmuzBuI=";
       }
       .${if enableUnfree then "unfree" else "free"};
     stripRoot = false;
@@ -48,10 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  patches = [
-    ./fix-cross-mingw-build.patch
-  ];
-
   postPatch = lib.optionalString stdenv.hostPlatform.isMinGW ''
     substituteInPlace CPP/7zip/7zip_gcc.mak C/7zip_gcc_c.mak \
       --replace windres.exe ${stdenv.cc.targetPrefix}windres
@@ -88,8 +99,15 @@ stdenv.mkDerivation (finalAttrs: {
     "CC=${stdenv.cc.targetPrefix}cc"
     "CXX=${stdenv.cc.targetPrefix}c++"
   ]
-  ++ lib.optionals useUasm [ "MY_ASM=uasm" ]
-  ++ lib.optionals (!useUasm && stdenv.hostPlatform.isx86) [ "USE_ASM=" ]
+  ++ lib.optionals useAsmc [
+    "MY_ASM=asmc"
+  ]
+  ++ lib.optionals useUasm [
+    "MY_ASM=uasm"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isx86 && !useAsmc && !useUasm) [
+    "USE_ASM="
+  ]
   # it's the compression code with the restriction, see DOC/License.txt
   ++ lib.optionals (!enableUnfree) [ "DISABLE_RAR_COMPRESS=true" ]
   ++ lib.optionals (stdenv.hostPlatform.isMinGW) [
@@ -97,7 +115,12 @@ stdenv.mkDerivation (finalAttrs: {
     "MSYSTEM=1"
   ];
 
-  nativeBuildInputs = lib.optionals useUasm [ uasm ];
+  nativeBuildInputs = lib.optionals useAsmc [ asmc-linux ] ++ lib.optionals useUasm [ uasm ];
+
+  outputs = [
+    "out"
+    "doc"
+  ];
 
   setupHook = ./setup-hook.sh;
 
@@ -136,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
       ++
         # and CPP/7zip/Compress/Rar* are unfree with the unRAR license restriction
         # the unRAR compression code is disabled by default
-        lib.optionals enableUnfree [ unfree ];
+        lib.optionals enableUnfree [ unfreeRedistributable ];
     maintainers = with lib.maintainers; [
       anna328p
       jk
