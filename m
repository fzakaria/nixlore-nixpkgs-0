From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sm64coopdx: fix coopnet not connecting
Date: Mon, 11 May 2026 23:48:50 +0000
Message-ID: <519201.patch.9b04b6c4d432@nixpkgs.nixlore.dev>
In-Reply-To: <519201@nixpkgs.nixlore.dev>
References: <519201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519201/commits/9b04b6c4d432258155ee14431619fd328e1fbedd
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #515678
---
 pkgs/by-name/sm/sm64coopdx/package.nix        | 27 +++++++++---
 .../sm/sm64coopdx/unvendor-coopnet.patch      | 42 +++++++++++++++++++
 2 files changed, 64 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/sm/sm64coopdx/unvendor-coopnet.patch

diff --git a/pkgs/by-name/sm/sm64coopdx/package.nix b/pkgs/by-name/sm/sm64coopdx/package.nix
index 42fab75dee7b..5e393fabd95f 100644
--- a/pkgs/by-name/sm/sm64coopdx/package.nix
+++ b/pkgs/by-name/sm/sm64coopdx/package.nix
@@ -6,6 +6,7 @@
   copyDesktopItems,
   makeDesktopItem,
   imagemagick,
+  pkg-config,
 
   curl,
   hexdump,
@@ -14,6 +15,7 @@
   stdenv,
   zlib,
   libGL,
+  coopnet ? null,
 
   sm64baserom,
   enableCoopNet ? true,
@@ -49,12 +51,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BIdKKIp6q9Vp2DByXzT9CJzOszFhjriiWBEqFwUT28M=";
   };
 
-  patches = [ ./no-update-check.patch ];
+  postPatch = ''
+    # make sure coopnet is properly unvendored
+    rm -r lib/coopnet
+  '';
+
+  patches = [
+    ./no-update-check.patch
+    ./unvendor-coopnet.patch
+  ];
 
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
     imagemagick
+    pkg-config
   ];
 
   buildInputs = [
@@ -65,7 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     zlib
     libGL
-  ];
+  ]
+  ++ lib.optional enableCoopNet coopnet;
 
   icon = "${finalAttrs.src}/res/icon.ico";
   desktopItems = [
@@ -116,10 +128,15 @@ stdenv.mkDerivation (finalAttrs: {
       magick icon-0.png -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/${finalAttrs.pname}.png
     done
 
-    # coopdx always tries to load resources from the binary's directory, with no obvious way to change. Thus this small wrapper script to always run from the /share directory that has all the resources
     mkdir -p $out/bin
-    makeWrapper $share/sm64coopdx $out/bin/sm64coopdx \
+    declare -a makeWrapperArgs=(
+      makeWrapper "$share/sm64coopdx" "$out/bin/sm64coopdx"
+      # coopdx always tries to load resources from the binary's directory, with no obvious way to change. So always run from the /share directory that has all the resources
       --chdir $share
+      # coopnet will not work without it
+      --set-default COOPNET_OVERRIDE_HASH 4878409451714253510
+    )
+    "''${makeWrapperArgs[@]}"
 
     runHook postInstall
   '';
@@ -145,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/coop-deluxe/sm64coopdx/releases/tag/${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
-      # The lua engine, discord sdk, and coopnet library are vendored pre-built. See https://github.com/coop-deluxe/sm64coopdx/tree/v1.0.3/lib
+      # The lua engine and discord sdk are vendored pre-built. See https://github.com/coop-deluxe/sm64coopdx/tree/v1.0.3/lib
       binaryNativeCode
     ];
   };
diff --git a/pkgs/by-name/sm/sm64coopdx/unvendor-coopnet.patch b/pkgs/by-name/sm/sm64coopdx/unvendor-coopnet.patch
new file mode 100644
index 000000000000..22ced746b110
--- /dev/null
+++ b/pkgs/by-name/sm/sm64coopdx/unvendor-coopnet.patch
@@ -0,0 +1,42 @@
+diff --git i/Makefile w/Makefile
+index 66b02100f..5e07f484e 100644
+--- i/Makefile
++++ w/Makefile
+@@ -968,33 +968,10 @@ endif
+ # CoopNet
+ COOPNET_LIBS :=
+ ifeq ($(COOPNET),1)
+-  ifeq ($(WINDOWS_BUILD),1)
+-    ifeq ($(TARGET_BITS), 32)
+-      LDFLAGS += -Llib/coopnet/win32 -l:libcoopnet.a -l:libjuice.a -lbcrypt -liphlpapi
+-    else
+-      LDFLAGS += -Llib/coopnet/win64 -l:libcoopnet.a -l:libjuice.a -lbcrypt -liphlpapi
+-    endif
+-  else ifeq ($(OSX_BUILD),1)
+-    ifeq ($(shell uname -m),arm64)
+-      LDFLAGS += -Wl,-rpath,@loader_path -L./lib/coopnet/mac_arm/ -l coopnet
+-      COOPNET_LIBS += ./lib/coopnet/mac_arm/libcoopnet.dylib
+-      COOPNET_LIBS += ./lib/coopnet/mac_arm/libjuice.1.6.2.dylib
+-    else
+-      LDFLAGS += -Wl,-rpath,@loader_path -L./lib/coopnet/mac_intel/ -l coopnet
+-      COOPNET_LIBS += ./lib/coopnet/mac_intel/libcoopnet.dylib
+-      COOPNET_LIBS += ./lib/coopnet/mac_intel/libjuice.1.6.2.dylib
+-    endif
+-  else ifeq ($(TARGET_RPI),1)
+-    ifneq (,$(findstring aarch64,$(machine)))
+-      LDFLAGS += -Llib/coopnet/linux -l:libcoopnet-arm64.a -l:libjuice-arm64.a
+-    else
+-      LDFLAGS += -Llib/coopnet/linux -l:libcoopnet-arm.a -l:libjuice-arm.a
+-    endif
+-  else ifeq ($(TARGET_RK3588),1)
+-    LDFLAGS += -Llib/coopnet/linux -l:libcoopnet-arm64.a -l:libjuice.a
+-  else
+-    LDFLAGS += -Llib/coopnet/linux -l:libcoopnet.a -l:libjuice.a
+-  endif
++  LDFLAGS += $(shell pkg-config --libs coopnet)
++  COOPNET_CFLAGS := $(shell pkg-config --cflags coopnet)
++  CC_CHECK_CFLAGS += $(COOPNET_CFLAGS)
++  CFLAGS += $(COOPNET_CFLAGS)
+ endif
+ 
+ # Network/Discord (ugh, needs cleanup)
