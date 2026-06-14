From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] irrlicht: migrate to by-name
Date: Sun, 14 Jun 2026 16:07:41 +0000
Message-ID: <531705.patch.d0235129ee62@nixpkgs.nixlore.dev>
In-Reply-To: <531705@nixpkgs.nixlore.dev>
References: <531705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531705/commits/d0235129ee62ecafaa86b6c257447caee387fcde
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/ir/irrlicht/mac.nix              | 48 ++++++++++++
 pkgs/by-name/ir/irrlicht/mac_device.patch     | 38 ++++++++++
 pkgs/by-name/ir/irrlicht/package.nix          | 75 +++++++++++++++++++
 .../libraries/irrlicht/default.nix            | 75 -------------------
 pkgs/development/libraries/irrlicht/mac.nix   | 48 ------------
 .../libraries/irrlicht/mac_device.patch       | 38 ----------
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 161 insertions(+), 163 deletions(-)
 create mode 100644 pkgs/by-name/ir/irrlicht/mac.nix
 create mode 100644 pkgs/by-name/ir/irrlicht/mac_device.patch
 create mode 100644 pkgs/by-name/ir/irrlicht/package.nix
 delete mode 100644 pkgs/development/libraries/irrlicht/default.nix
 delete mode 100644 pkgs/development/libraries/irrlicht/mac.nix
 delete mode 100644 pkgs/development/libraries/irrlicht/mac_device.patch

diff --git a/pkgs/by-name/ir/irrlicht/mac.nix b/pkgs/by-name/ir/irrlicht/mac.nix
new file mode 100644
index 000000000000..32d47fcaaee4
--- /dev/null
+++ b/pkgs/by-name/ir/irrlicht/mac.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  version,
+  linuxSrc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "irrlicht-mac";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "quiark";
+    repo = "IrrlichtCMake";
+    rev = "523a5e6ef84be67c3014f7b822b97acfced536ce";
+    hash = "sha256-scV1eiLWG1aTUNwW528hAzCjN+xvDKHh5cTQL3y2UIE=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postUnpack = ''
+    cp -r ${linuxSrc}/* $sourceRoot/
+    chmod -R 777 $sourceRoot
+  '';
+
+  patches = [ ./mac_device.patch ];
+
+  cmakeFlags = [
+    "-DIRRLICHT_STATIC_LIBRARY=ON"
+    "-DIRRLICHT_BUILD_EXAMPLES=OFF"
+    "-DIRRLICHT_INSTALL_MEDIA_FILES=OFF"
+    "-DIRRLICHT_ENABLE_X11_SUPPORT=OFF"
+    "-DIRRLICHT_BUILD_TOOLS=OFF"
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    homepage = "https://irrlicht.sourceforge.net/";
+    license = lib.licenses.zlib;
+    description = "Open source high performance realtime 3D engine written in C++";
+    platforms = lib.platforms.darwin;
+    broken = true;
+  };
+})
diff --git a/pkgs/by-name/ir/irrlicht/mac_device.patch b/pkgs/by-name/ir/irrlicht/mac_device.patch
new file mode 100644
index 000000000000..2cd402938286
--- /dev/null
+++ b/pkgs/by-name/ir/irrlicht/mac_device.patch
@@ -0,0 +1,38 @@
+--- a/source/Irrlicht/MacOSX/CIrrDeviceMacOSX.mm
++++ b/source/Irrlicht/MacOSX/CIrrDeviceMacOSX.mm
+@@ -39,7 +39,7 @@
+ #include <IOKit/hidsystem/IOHIDUsageTables.h>
+ #else
+ /* The header was moved here in Mac OS X 10.1 */
+-#include <Kernel/IOKit/hidsystem/IOHIDUsageTables.h>
++#include <IOKit/hid/IOHIDUsageTables.h>
+ #endif
+ #include <IOKit/hid/IOHIDLib.h>
+ #include <IOKit/hid/IOHIDKeys.h>
+@@ -496,7 +496,7 @@
+ 		{
+ 			[[NSAutoreleasePool alloc] init];
+ 			[NSApplication sharedApplication];
+-			[NSApp setDelegate:(id<NSFileManagerDelegate>)[[[AppDelegate alloc] initWithDevice:this] autorelease]];
++			[NSApp setDelegate:(id<NSApplicationDelegate>)[[[AppDelegate alloc] initWithDevice:this] autorelease]];
+ 			[NSBundle loadNibNamed:@"MainMenu" owner:[NSApp delegate]];
+ 			[NSApp finishLaunching];
+ 		}
+@@ -642,7 +642,7 @@
+ 						NSOpenGLPFASamples, (NSOpenGLPixelFormatAttribute)CreationParams.AntiAlias,
+ 						NSOpenGLPFAStencilSize, (NSOpenGLPixelFormatAttribute)(CreationParams.Stencilbuffer?1:0),
+ 						NSOpenGLPFADoubleBuffer,
+-						(NSOpenGLPixelFormatAttribute)nil
++						(NSOpenGLPixelFormatAttribute)0
+ 					};
+ 
+ 					if (CreationParams.AntiAlias<2)
+@@ -668,7 +668,7 @@
+ 						{
+ 							// Third try without Doublebuffer
+ 							os::Printer::log("No doublebuffering available.", ELL_WARNING);
+-							windowattribs[14]=(NSOpenGLPixelFormatAttribute)nil;
++							windowattribs[14]=(NSOpenGLPixelFormatAttribute)0;
+ 						}
+ 
+ 						format = [[NSOpenGLPixelFormat alloc] initWithAttributes:windowattribs];
diff --git a/pkgs/by-name/ir/irrlicht/package.nix b/pkgs/by-name/ir/irrlicht/package.nix
new file mode 100644
index 000000000000..f191ed8e801b
--- /dev/null
+++ b/pkgs/by-name/ir/irrlicht/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchzip,
+  libGLU,
+  libGL,
+  libxrandr,
+  libx11,
+  libxxf86vm,
+  zlib,
+}:
+
+let
+  version = "1.8.5";
+
+  linuxSrc = fetchzip {
+    url = "mirror://sourceforge/irrlicht/irrlicht-${version}.zip";
+    hash = "sha256-cTkzxquMLl84/cSDZnSSQsmXRX/htV8M5NUTbnQuHoM=";
+  };
+in
+
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./mac.nix {
+    inherit version linuxSrc;
+  }
+else
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "irrlicht";
+    inherit version;
+
+    src = linuxSrc;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    postPatch = ''
+      sed -i -e '/sys\/sysctl.h/d' source/Irrlicht/COSOperator.cpp
+    ''
+    + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+      substituteInPlace source/Irrlicht/Makefile \
+        --replace "-DIRRLICHT_EXPORTS=1" "-DIRRLICHT_EXPORTS=1 -DPNG_ARM_NEON_OPT=0"
+    '';
+
+    preConfigure = ''
+      cd source/Irrlicht
+    '';
+
+    preBuild = ''
+      makeFlagsArray+=(sharedlib NDEBUG=1 LDFLAGS="-lX11 -lGL -lXxf86vm")
+    '';
+
+    enableParallelBuilding = true;
+
+    preInstall = ''
+      sed -i s,/usr/local/lib,$out/lib, Makefile
+      mkdir -p $out/lib
+    '';
+
+    buildInputs = [
+      libGLU
+      libGL
+      libxrandr
+      libx11
+      libxxf86vm
+    ]
+    ++ lib.optional stdenv.hostPlatform.isAarch64 zlib;
+
+    meta = {
+      homepage = "https://irrlicht.sourceforge.io/";
+      license = lib.licenses.zlib;
+      description = "Open source high performance realtime 3D engine written in C++";
+      platforms = lib.platforms.linux;
+    };
+  })
diff --git a/pkgs/development/libraries/irrlicht/default.nix b/pkgs/development/libraries/irrlicht/default.nix
deleted file mode 100644
index f191ed8e801b..000000000000
--- a/pkgs/development/libraries/irrlicht/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-  fetchzip,
-  libGLU,
-  libGL,
-  libxrandr,
-  libx11,
-  libxxf86vm,
-  zlib,
-}:
-
-let
-  version = "1.8.5";
-
-  linuxSrc = fetchzip {
-    url = "mirror://sourceforge/irrlicht/irrlicht-${version}.zip";
-    hash = "sha256-cTkzxquMLl84/cSDZnSSQsmXRX/htV8M5NUTbnQuHoM=";
-  };
-in
-
-if stdenv.hostPlatform.isDarwin then
-  callPackage ./mac.nix {
-    inherit version linuxSrc;
-  }
-else
-  stdenv.mkDerivation (finalAttrs: {
-    pname = "irrlicht";
-    inherit version;
-
-    src = linuxSrc;
-
-    __structuredAttrs = true;
-    strictDeps = true;
-
-    postPatch = ''
-      sed -i -e '/sys\/sysctl.h/d' source/Irrlicht/COSOperator.cpp
-    ''
-    + lib.optionalString stdenv.hostPlatform.isAarch64 ''
-      substituteInPlace source/Irrlicht/Makefile \
-        --replace "-DIRRLICHT_EXPORTS=1" "-DIRRLICHT_EXPORTS=1 -DPNG_ARM_NEON_OPT=0"
-    '';
-
-    preConfigure = ''
-      cd source/Irrlicht
-    '';
-
-    preBuild = ''
-      makeFlagsArray+=(sharedlib NDEBUG=1 LDFLAGS="-lX11 -lGL -lXxf86vm")
-    '';
-
-    enableParallelBuilding = true;
-
-    preInstall = ''
-      sed -i s,/usr/local/lib,$out/lib, Makefile
-      mkdir -p $out/lib
-    '';
-
-    buildInputs = [
-      libGLU
-      libGL
-      libxrandr
-      libx11
-      libxxf86vm
-    ]
-    ++ lib.optional stdenv.hostPlatform.isAarch64 zlib;
-
-    meta = {
-      homepage = "https://irrlicht.sourceforge.io/";
-      license = lib.licenses.zlib;
-      description = "Open source high performance realtime 3D engine written in C++";
-      platforms = lib.platforms.linux;
-    };
-  })
diff --git a/pkgs/development/libraries/irrlicht/mac.nix b/pkgs/development/libraries/irrlicht/mac.nix
deleted file mode 100644
index 32d47fcaaee4..000000000000
--- a/pkgs/development/libraries/irrlicht/mac.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  version,
-  linuxSrc,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "irrlicht-mac";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "quiark";
-    repo = "IrrlichtCMake";
-    rev = "523a5e6ef84be67c3014f7b822b97acfced536ce";
-    hash = "sha256-scV1eiLWG1aTUNwW528hAzCjN+xvDKHh5cTQL3y2UIE=";
-  };
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  postUnpack = ''
-    cp -r ${linuxSrc}/* $sourceRoot/
-    chmod -R 777 $sourceRoot
-  '';
-
-  patches = [ ./mac_device.patch ];
-
-  cmakeFlags = [
-    "-DIRRLICHT_STATIC_LIBRARY=ON"
-    "-DIRRLICHT_BUILD_EXAMPLES=OFF"
-    "-DIRRLICHT_INSTALL_MEDIA_FILES=OFF"
-    "-DIRRLICHT_ENABLE_X11_SUPPORT=OFF"
-    "-DIRRLICHT_BUILD_TOOLS=OFF"
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = {
-    homepage = "https://irrlicht.sourceforge.net/";
-    license = lib.licenses.zlib;
-    description = "Open source high performance realtime 3D engine written in C++";
-    platforms = lib.platforms.darwin;
-    broken = true;
-  };
-})
diff --git a/pkgs/development/libraries/irrlicht/mac_device.patch b/pkgs/development/libraries/irrlicht/mac_device.patch
deleted file mode 100644
index 2cd402938286..000000000000
--- a/pkgs/development/libraries/irrlicht/mac_device.patch
+++ /dev/null
@@ -1,38 +0,0 @@
---- a/source/Irrlicht/MacOSX/CIrrDeviceMacOSX.mm
-+++ b/source/Irrlicht/MacOSX/CIrrDeviceMacOSX.mm
-@@ -39,7 +39,7 @@
- #include <IOKit/hidsystem/IOHIDUsageTables.h>
- #else
- /* The header was moved here in Mac OS X 10.1 */
--#include <Kernel/IOKit/hidsystem/IOHIDUsageTables.h>
-+#include <IOKit/hid/IOHIDUsageTables.h>
- #endif
- #include <IOKit/hid/IOHIDLib.h>
- #include <IOKit/hid/IOHIDKeys.h>
-@@ -496,7 +496,7 @@
- 		{
- 			[[NSAutoreleasePool alloc] init];
- 			[NSApplication sharedApplication];
--			[NSApp setDelegate:(id<NSFileManagerDelegate>)[[[AppDelegate alloc] initWithDevice:this] autorelease]];
-+			[NSApp setDelegate:(id<NSApplicationDelegate>)[[[AppDelegate alloc] initWithDevice:this] autorelease]];
- 			[NSBundle loadNibNamed:@"MainMenu" owner:[NSApp delegate]];
- 			[NSApp finishLaunching];
- 		}
-@@ -642,7 +642,7 @@
- 						NSOpenGLPFASamples, (NSOpenGLPixelFormatAttribute)CreationParams.AntiAlias,
- 						NSOpenGLPFAStencilSize, (NSOpenGLPixelFormatAttribute)(CreationParams.Stencilbuffer?1:0),
- 						NSOpenGLPFADoubleBuffer,
--						(NSOpenGLPixelFormatAttribute)nil
-+						(NSOpenGLPixelFormatAttribute)0
- 					};
- 
- 					if (CreationParams.AntiAlias<2)
-@@ -668,7 +668,7 @@
- 						{
- 							// Third try without Doublebuffer
- 							os::Printer::log("No doublebuffering available.", ELL_WARNING);
--							windowattribs[14]=(NSOpenGLPixelFormatAttribute)nil;
-+							windowattribs[14]=(NSOpenGLPixelFormatAttribute)0;
- 						}
- 
- 						format = [[NSOpenGLPixelFormat alloc] initWithAttributes:windowattribs];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 550d620c402c..d3ad9811489d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5551,8 +5551,6 @@ with pkgs;
 
   ios-cross-compile = callPackage ../development/compilers/ios-cross-compile/9.2.nix { };
 
-  irrlicht = callPackage ../development/libraries/irrlicht { };
-
   iso-flags-png-320x240 = iso-flags.overrideAttrs (oldAttrs: {
     buildFlags = [ "png-country-320x240-fancy" ];
     installPhase = ''
