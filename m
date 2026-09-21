From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] egoboo: 2.7.3 -> 2.8.1, fix build on darwin
Date: Mon, 21 Sep 2026 04:11:15 +0000
Message-ID: <565409.patch.e74f75159fd5@nixpkgs.nixlore.dev>
In-Reply-To: <565409@nixpkgs.nixlore.dev>
References: <565409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565409/commits/e74f75159fd5b5f9cfc08100f40f0f2027a62c59
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/egoboo/egoboo-fix-build.patch |  68 ++++++++++++
 .../by-name/eg/egoboo/egoboo-fix-darwin.patch |  69 ++++++++++++
 .../by-name/eg/egoboo/egoboo-fix-physfs.patch |  24 +++++
 pkgs/by-name/eg/egoboo/package.nix            | 100 ++++++++++--------
 4 files changed, 216 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/eg/egoboo/egoboo-fix-build.patch
 create mode 100644 pkgs/by-name/eg/egoboo/egoboo-fix-darwin.patch
 create mode 100644 pkgs/by-name/eg/egoboo/egoboo-fix-physfs.patch

diff --git a/pkgs/by-name/eg/egoboo/egoboo-fix-build.patch b/pkgs/by-name/eg/egoboo/egoboo-fix-build.patch
new file mode 100644
index 000000000000..2e7d384b571b
--- /dev/null
+++ b/pkgs/by-name/eg/egoboo/egoboo-fix-build.patch
@@ -0,0 +1,68 @@
+--- a/src/game/game.c
++++ b/src/game/game.c
+@@ -2052,8 +2052,8 @@
+         if (( CAM_TURN_GOOD == PCamera->turn_mode && 1 == local_numlpla ) ||
+             !control_is_pressed( INPUT_DEVICE_KEYBOARD, CONTROL_CAMERA ) )
+         {
+-            joy_pos.x = ( control_is_pressed( INPUT_DEVICE_KEYBOARD,  CONTROL_RIGHT ) - control_is_pressed( INPUT_DEVICE_KEYBOARD,  CONTROL_LEFT ) );
+-            joy_pos.y = ( control_is_pressed( INPUT_DEVICE_KEYBOARD,  CONTROL_DOWN ) - control_is_pressed( INPUT_DEVICE_KEYBOARD,  CONTROL_UP ) );
++            joy_pos.x = ( (int)control_is_pressed( INPUT_DEVICE_KEYBOARD,  CONTROL_RIGHT ) - (int)control_is_pressed( INPUT_DEVICE_KEYBOARD,  CONTROL_LEFT ) );
++            joy_pos.y = ( (int)control_is_pressed( INPUT_DEVICE_KEYBOARD,  CONTROL_DOWN ) - (int)control_is_pressed( INPUT_DEVICE_KEYBOARD,  CONTROL_UP ) );
+ 
+             if ( CAM_TURN_GOOD == PCamera->turn_mode &&
+                  1 == local_numlpla )  joy_pos.x = 0;
+--- a/src/enet/Makefile
++++ b/src/enet/Makefile
+@@ -4,7 +4,7 @@
+ ENET_SRCLST	:= host.c list.c memory.c packet.c peer.c protocol.c unix.c
+ ENET_OBJLST	:= $(ENET_SRCLST:.c=.o)
+ 
+-CC      := gcc
++CC      := cc
+ OPT     := -Os
+ INC     := -Iinclude
+ CFLAGS  := $(OPT) $(INC)
+--- a/src/game/platform/file_linux.c
++++ b/src/game/platform/file_linux.c
+@@ -34,6 +34,7 @@
+ #include <sys/types.h>
+ #include <sys/stat.h>
+ #include <sys/dir.h>
++#include <limits.h>
+ #include "egoboo_mem.h"
+ 
+ //--------------------------------------------------------------------------------------------
+@@ -74,9 +75,9 @@
+     // so that the program will compile and install just like any other
+     // .rpm or .deb package.
+ 
+-    strncpy( linux_configPath, PREFIX "/etc/egoboo-2.x",         SDL_arraysize( linux_configPath ) );
+-    strncpy( linux_binaryPath, PREFIX "/games/",                  SDL_arraysize( linux_binaryPath ) );
+-    strncpy( linux_dataPath,   PREFIX "/share/games/egoboo-2.x", SDL_arraysize( linux_dataPath ) );
++    strncpy( linux_configPath, PREFIX "/share/egoboo",         SDL_arraysize( linux_configPath ) );
++    strncpy( linux_binaryPath, PREFIX "/bin/",                  SDL_arraysize( linux_binaryPath ) );
++    strncpy( linux_dataPath,   PREFIX "/share/egoboo", SDL_arraysize( linux_dataPath ) );
+ #else
+     // these are read-only directories
+     strncpy( linux_configPath, "/etc/egoboo-2.x/",         SDL_arraysize( linux_configPath ) );
+--- a/src/game/file_formats/id_md2.c
++++ b/src/game/file_formats/id_md2.c
+@@ -24,7 +24,7 @@
+ #include "id_md2.h"
+ #include "egoboo_vfs.h"
+ 
+-#include <malloc.h>
++#include <stdlib.h>
+ 
+ //--------------------------------------------------------------------------------------------
+ //--------------------------------------------------------------------------------------------
+--- a/src/game/system.h
++++ b/src/game/system.h
+@@ -24,6 +24,7 @@
+ /// use a higher performance timer than SDL provides on Windows machines.
+ 
+ #include <stdlib.h>
++#include <stdarg.h>
+ 
+ //--------------------------------------------------------------------------------------------
+ //--------------------------------------------------------------------------------------------
diff --git a/pkgs/by-name/eg/egoboo/egoboo-fix-darwin.patch b/pkgs/by-name/eg/egoboo/egoboo-fix-darwin.patch
new file mode 100644
index 000000000000..e8df976cbbf9
--- /dev/null
+++ b/pkgs/by-name/eg/egoboo/egoboo-fix-darwin.patch
@@ -0,0 +1,69 @@
+--- a/src/game/Makefile
++++ b/src/game/Makefile
+@@ -16,7 +16,7 @@
+ 	script_functions.c server.c sound.c texture.c ui.c egoboo.c physics.c\
+ 	egoboo_process.c ChrList.c EncList.c PrtList.c egoboo_object.c
+ 
+-EGO_PLATFORM    := platform/file_linux.c platform/sys_linux.c
++EGO_PLATFORM    := platform/file_linux.c platform/sys_mac.c
+ EGO_FILE_FORMAT := $(wildcard ./file_formats/*.c)
+ EGO_EXTENSIONS  := $(wildcard ./extensions/*.c)
+ 
+@@ -32,17 +32,17 @@
+ #---------------------
+ # the compiler options
+ 
+-CC      := gcc
++CC      := cc
+ INC     := -I. -I.. -I../enet/include ${SDLCONF_I} -I./extensions -I./file_formats -I./platform
+-LDFLAGS := ${SDLCONF_L} -L../enet/lib -lSDL_ttf -lSDL_mixer -lGL -lGLU -lSDL_image -lphysfs -lenet
++LDFLAGS := ${SDLCONF_L} -L../enet/lib -lSDL_ttf -lSDL_mixer -framework OpenGL -lSDL_image -lphysfs -lenet
+ 
+ # use different options if the environmental variable PREFIX is defined
+ ifdef ($(PREFIX),"")
+ 	OPT := -Os -Wall
+ else
+ 	OPT := -Os -Wall -DPREFIX=\"${PREFIX}\" -D_NIX_PREFIX
+ endif
+
+ CFLAGS  := ${OPT} ${INC}
+ 
+ #------------------------------------
+--- a/src/game/platform/sys_mac.c
++++ b/src/game/platform/sys_mac.c
+@@ -21,7 +21,7 @@
+ /// @brief Implementation of mac system-dependent functions
+ /// @details
+ 
+-#include "System.h"
++#include "system.h"
+ 
+ #include "file_common.h" /* for NULL */
+ #include <sys/time.h>
+--- a/src/OSX/Info.plist
++++ b/src/OSX/Info.plist
+@@ -5,7 +5,7 @@
+ 	<key>CFBundleDevelopmentRegion</key>
+ 	<string>English</string>
+ 	<key>CFBundleExecutable</key>
+-	<string>${EXECUTABLE_NAME}</string>
++	<string>egoboo</string>
+ 	<key>CFBundleIconFile</key>
+ 	<string>skull</string>
+ 	<key>CFBundleIdentifier</key>
+@@ -13,13 +13,13 @@
+ 	<key>CFBundleInfoDictionaryVersion</key>
+ 	<string>6.0</string>
+ 	<key>CFBundleName</key>
+-	<string>${PRODUCT_NAME}</string>
++	<string>Egoboo</string>
+ 	<key>CFBundlePackageType</key>
+ 	<string>APPL</string>
+ 	<key>CFBundleSignature</key>
+ 	<string>????</string>
+ 	<key>CFBundleVersion</key>
+-	<string>2.6.7 beta</string>
++	<string>2.8.1</string>
+ 	<key>NSMainNibFile</key>
+ 	<string>SDLMain</string>
+ 	<key>NSPrincipalClass</key>
diff --git a/pkgs/by-name/eg/egoboo/egoboo-fix-physfs.patch b/pkgs/by-name/eg/egoboo/egoboo-fix-physfs.patch
new file mode 100644
index 000000000000..beff31604e41
--- /dev/null
+++ b/pkgs/by-name/eg/egoboo/egoboo-fix-physfs.patch
@@ -0,0 +1,24 @@
+--- a/src/game/egoboo_vfs.c
++++ b/src/game/egoboo_vfs.c
+@@ -1251,7 +1251,9 @@
+     }
+     else if ( vfs_physfs == pfile->type )
+     {
+-        retval = PHYSFS_readSLE64( pfile->ptr.p, val );
++        PHYSFS_sint64 itmp;
++        retval = PHYSFS_readSLE64( pfile->ptr.p, &itmp );
++        if ( retval ) *val = (Sint64)itmp;
+ 
+         error = ( 0 == retval );
+     }
+@@ -1283,7 +1285,9 @@
+     }
+     else if ( vfs_physfs == pfile->type )
+     {
+-        retval = PHYSFS_readULE64( pfile->ptr.p, val );
++        PHYSFS_uint64 itmp;
++        retval = PHYSFS_readULE64( pfile->ptr.p, &itmp );
++        if ( retval ) *val = (Uint64)itmp;
+ 
+         error = ( 0 == retval );
+     }
diff --git a/pkgs/by-name/eg/egoboo/package.nix b/pkgs/by-name/eg/egoboo/package.nix
index 65e54c85f8a9..9ac0b633c04a 100644
--- a/pkgs/by-name/eg/egoboo/package.nix
+++ b/pkgs/by-name/eg/egoboo/package.nix
@@ -8,77 +8,87 @@
   SDL_mixer,
   SDL_image,
   SDL_ttf,
+  physfs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  # pf5234 (a developer?) at freenode #egoboo told me that I better use 2.7.3 until
-  # they fix more, because it even has at least one bugs less than 2.7.4.
-  # 2.8.0 does not start properly on linux
-  # They just starting making that 2.8.0 work on linux.
   pname = "egoboo";
-  version = "2.7.3";
+  version = "2.8.1";
+
+  __structuredAttrs = true;
 
   src = fetchurl {
     url = "mirror://sourceforge/egoboo/egoboo-${finalAttrs.version}.tar.gz";
-    sha256 = "18cjgp9kakrsa90jcb4cl8hhh9k57mi5d1sy5ijjpd3p7zl647hd";
+    hash = "sha256-omlBh9KKeq30yjubemxtzTuwPsjxRUNcdEu3evtfTCY=";
   };
 
-  buildPhase = ''
-    cd source
-    make -C enet all
-    # The target 'all' has trouble
-    make -C game -f Makefile.unix egoboo
-  '';
+  patches = [
+    ./egoboo-fix-build.patch
+    ./egoboo-fix-physfs.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ./egoboo-fix-darwin.patch
+  ];
 
-  # The user will need to have all the files in '.' to run egoboo, with
-  # writeable controls.txt and setup.txt
-  installPhase = ''
-    mkdir -p $out/share/egoboo-${finalAttrs.version}
-    cp -v game/egoboo $out/share/egoboo-${finalAttrs.version}
-    cd ..
-    cp -v -Rd controls.txt setup.txt players modules basicdat $out/share/egoboo-${finalAttrs.version}
-  '';
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    SDL
+  ];
 
   buildInputs = [
-    libGLU
-    libGL
     SDL
     SDL_mixer
     SDL_image
     SDL_ttf
+    physfs
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libGLU
+    libGL
   ];
 
-  /*
-    This big commented thing may be needed for versions 2.8.0 or beyond
-    I keep it here for future updates.
+  env = {
+    NIX_CFLAGS_COMPILE = "-fcommon";
+    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-lm";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    make -C src PREFIX=$out
+    runHook postBuild
+  '';
 
-    # Some files have to go to $HOME, but we put them in the 'shared'.
-    patchPhase = ''
-      sed -i -e 's,''${HOME}/.''${PROJ_NAME},''${PREFIX}/share/games/''${PROJ_NAME},g' Makefile
-    '';
+  installPhase = ''
+    runHook preInstall
 
-    preBuild = ''
-      makeFlags=PREFIX=$out
-    '';
-  */
+    install -Dm755 src/game/egoboo-2.x $out/bin/egoboo
 
-  env = {
-    # Workaround build failure on -fno-common toolchains like upstream
-    # gcc-10. Otherwise build fails as:
-    #   ld: mad.o:(.bss+0x233800): multiple definition of `tile_dict'; camera.o:(.bss+0x140): first defined here
-    NIX_CFLAGS_COMPILE = "-fcommon";
+    mkdir -p $out/share/egoboo
+    cp -r controls.txt setup.txt basicdat modules \
+      $out/share/egoboo/
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications/Egoboo.app/Contents/{MacOS,Resources}
 
-    NIX_LDFLAGS = "-lm";
-  };
+    install -Dm755 src/game/egoboo-2.x \
+      $out/Applications/Egoboo.app/Contents/MacOS/egoboo
+
+    install -Dm644 src/OSX/Info.plist \
+      $out/Applications/Egoboo.app/Contents/Info.plist
+
+    install -Dm644 src/OSX/skull.icns \
+      $out/Applications/Egoboo.app/Contents/Resources/skull.icns
+  ''
+  + ''
+    runHook postInstall
+  '';
 
   meta = {
     description = "3D dungeon crawling adventure";
-
     homepage = "https://egoboo.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
-
-    # I take it out of hydra as it does not work as well as I'd like
-    # maintainers = [ ];
-    # platforms = lib.platforms.all;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "egoboo";
   };
 })
