From: =?utf-8?q?Marco_K=C3=B6pcke?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] jetbrains.*: sort parameters and inputs alphabetically
Date: Sun, 16 Aug 2026 13:50:19 +0000
Message-ID: <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
In-Reply-To: <553326@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326/commits/c9211d1b1fb6e488481a1f764e5b560655ebd35d
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/builder/darwin.nix      |  2 +
 .../editors/jetbrains/builder/default.nix     |  4 +-
 .../editors/jetbrains/builder/linux.nix       | 71 ++++++++++---------
 .../editors/jetbrains/default.nix             |  8 +--
 .../jetbrains/hooks/cython-debug-speedups.nix |  2 +
 .../editors/jetbrains/hooks/shared-libs.nix   |  4 +-
 .../editors/jetbrains/ides/clion.nix          | 18 ++---
 .../editors/jetbrains/ides/datagrip.nix       |  9 +--
 .../editors/jetbrains/ides/dataspell.nix      | 10 +--
 .../editors/jetbrains/ides/gateway.nix        |  8 ++-
 .../editors/jetbrains/ides/goland.nix         |  8 ++-
 .../editors/jetbrains/ides/idea-oss.nix       |  4 +-
 .../editors/jetbrains/ides/idea.nix           | 14 ++--
 .../editors/jetbrains/ides/mps.nix            |  9 +--
 .../editors/jetbrains/ides/phpstorm.nix       |  8 ++-
 .../editors/jetbrains/ides/pycharm-oss.nix    | 10 ++-
 .../editors/jetbrains/ides/pycharm.nix        | 12 ++--
 .../editors/jetbrains/ides/rider.nix          | 31 +++++---
 .../editors/jetbrains/ides/ruby-mine.nix      |  8 ++-
 .../editors/jetbrains/ides/rust-rover.nix     | 22 +++---
 .../editors/jetbrains/ides/webstorm.nix       |  8 ++-
 .../editors/jetbrains/plugins/default.nix     | 10 +--
 .../editors/jetbrains/plugins/tests.nix       | 15 ++--
 .../editors/jetbrains/source/build.nix        | 29 +++++---
 .../editors/jetbrains/source/jps_repo.nix     |  7 +-
 25 files changed, 201 insertions(+), 130 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/builder/darwin.nix b/pkgs/applications/editors/jetbrains/builder/darwin.nix
index cbff08c7a606..247ae522b39a 100644
--- a/pkgs/applications/editors/jetbrains/builder/darwin.nix
+++ b/pkgs/applications/editors/jetbrains/builder/darwin.nix
@@ -1,9 +1,11 @@
 # Darwin-specific base builder.
 
 {
+  # keep-sorted start
   lib,
   stdenvNoCC,
   undmg,
+  # keep-sorted end
 
   excludeDrvArgNames,
   ...
diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
index f9af1e8268a4..1728ea3571c1 100644
--- a/pkgs/applications/editors/jetbrains/builder/default.nix
+++ b/pkgs/applications/editors/jetbrains/builder/default.nix
@@ -1,9 +1,11 @@
 # Builder for JetBrains IDEs (`mkJetBrainsProduct`)
 
 {
+  # keep-sorted start
+  callPackage,
   lib,
   stdenv,
-  callPackage,
+  # keep-sorted end
 
   vmopts ? null,
 }:
diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
index 8e2b738514ee..2a7987d36d35 100644
--- a/pkgs/applications/editors/jetbrains/builder/linux.nix
+++ b/pkgs/applications/editors/jetbrains/builder/linux.nix
@@ -1,37 +1,27 @@
 # Linux-specific base builder.
 
 {
-  stdenv,
-  lib,
-  makeDesktopItem,
-  makeWrapper,
-  patchelf,
-  writeText,
-  coreutils,
-  gnugrep,
-  which,
-  git,
-  unzip,
-  libsecret,
-  libnotify,
-  udev,
-  e2fsprogs,
-  python3,
-  autoPatchelfHook,
-  glibcLocales,
-  fontconfig,
-  libGL,
-  libx11,
-
-  # bundled jcef-plugin
+  # keep-sorted start
   alsa-lib,
   at-spi2-atk,
   at-spi2-core,
   atk,
+  autoPatchelfHook,
   cairo,
+  coreutils,
   cups,
   dbus,
+  e2fsprogs,
+  fontconfig,
+  git,
+  glibcLocales,
+  gnugrep,
+  lib,
+  libGL,
   libgbm,
+  libnotify,
+  libsecret,
+  libx11,
   libxcb,
   libxcomposite,
   libxdamage,
@@ -39,9 +29,19 @@
   libxfixes,
   libxkbcommon,
   libxrandr,
+  makeDesktopItem,
+  makeWrapper,
   nspr,
   nss,
   pango,
+  patchelf,
+  python3,
+  stdenv,
+  udev,
+  unzip,
+  which,
+  writeText,
+  # keep-sorted end
 
   vmopts ? null,
   excludeDrvArgNames,
@@ -96,12 +96,7 @@ lib.extendMkDerivation {
       inherit desktopItem vmoptsIDE vmoptsFile;
 
       buildInputs = buildInputs ++ [
-        stdenv.cc.cc
-        fontconfig
-        libGL
-        libx11
-        # required for the bundled jcef-plugin
-        udev
+        # keep-sorted start
         alsa-lib
         at-spi2-atk
         at-spi2-core
@@ -109,7 +104,10 @@ lib.extendMkDerivation {
         cairo
         cups
         dbus
+        fontconfig
+        libGL
         libgbm
+        libx11
         libxcb
         libxcomposite
         libxdamage
@@ -120,13 +118,18 @@ lib.extendMkDerivation {
         nspr
         nss
         pango
+        stdenv.cc.cc
+        udev
+        # keep-sorted end
       ];
 
       nativeBuildInputs = nativeBuildInputs ++ [
+        # keep-sorted start
+        autoPatchelfHook
         makeWrapper
         patchelf
         unzip
-        autoPatchelfHook
+        # keep-sorted end
       ];
 
       postPatch = ''
@@ -161,11 +164,9 @@ lib.extendMkDerivation {
         fi
         echo -Djna.library.path=${
           lib.makeLibraryPath [
-            libsecret
             e2fsprogs
             libnotify
-            # Required for Help -> Collect Logs
-            # in at least rider and goland
+            libsecret
             udev
           ]
         } >> $vmopts_file
@@ -199,11 +200,11 @@ lib.extendMkDerivation {
           wrapProgram  "$launcher" \
             --prefix PATH : "${
               lib.makeBinPath [
-                jdk
                 coreutils
+                git
                 gnugrep
+                jdk
                 which
-                git
               ]
             }" \
             --suffix PATH : "${lib.makeBinPath [ python3 ]}" \
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 0825655eb876..f9fd6cdb2a5b 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -1,10 +1,10 @@
 {
-  lib,
+  # keep-sorted start
+  callPackage,
   config,
+  lib,
   stdenv,
-  callPackage,
-
-  jetbrains,
+  # keep-sorted end
 
   vmopts ? null,
 }:
diff --git a/pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups.nix b/pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups.nix
index d0c274fea34d..4d2901368a43 100644
--- a/pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups.nix
+++ b/pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups.nix
@@ -1,8 +1,10 @@
 {
+  # keep-sorted start
   bash,
   lib,
   makeSetupHook,
   python3,
+  # keep-sorted end
 }:
 /**
   See https://www.jetbrains.com/help/pycharm/2026.2/cython-speedups.html
diff --git a/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix b/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
index 73c90392fc35..9207897e3314 100644
--- a/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
+++ b/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
@@ -1,8 +1,10 @@
 {
+  # keep-sorted start
   lib,
-  stdenv,
   makeSetupHook,
   patchelf,
+  stdenv,
+  # keep-sorted end
 }:
 makeSetupHook {
   name = "shared-libs-hook";
diff --git a/pkgs/applications/editors/jetbrains/ides/clion.nix b/pkgs/applications/editors/jetbrains/ides/clion.nix
index 93016d2e056b..972213c543c8 100644
--- a/pkgs/applications/editors/jetbrains/ides/clion.nix
+++ b/pkgs/applications/editors/jetbrains/ides/clion.nix
@@ -1,19 +1,21 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
+  dotnetCorePackages,
+  expat,
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
-  dotnetCorePackages,
-  python3,
-  openssl,
+  lib,
   libxcrypt-legacy,
+  libxml2,
   lttng-ust_2_12,
   musl,
-  expat,
-  libxml2,
+  openssl,
+  python3,
+  stdenv,
   xz,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/applications/editors/jetbrains/ides/datagrip.nix b/pkgs/applications/editors/jetbrains/ides/datagrip.nix
index f0967ff22ab6..d040d2c2857c 100644
--- a/pkgs/applications/editors/jetbrains/ides/datagrip.nix
+++ b/pkgs/applications/editors/jetbrains/ides/datagrip.nix
@@ -1,11 +1,12 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
-
+  lib,
+  stdenv,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/applications/editors/jetbrains/ides/dataspell.nix b/pkgs/applications/editors/jetbrains/ides/dataspell.nix
index ae5fc403a7e9..a85e81876982 100644
--- a/pkgs/applications/editors/jetbrains/ides/dataspell.nix
+++ b/pkgs/applications/editors/jetbrains/ides/dataspell.nix
@@ -1,13 +1,15 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start case=no
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
+  lib,
   libgcc,
-  runCommand,
   R,
+  runCommand,
+  stdenv,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/applications/editors/jetbrains/ides/gateway.nix b/pkgs/applications/editors/jetbrains/ides/gateway.nix
index 54ff1f89623b..05c00274511d 100644
--- a/pkgs/applications/editors/jetbrains/ides/gateway.nix
+++ b/pkgs/applications/editors/jetbrains/ides/gateway.nix
@@ -1,11 +1,13 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
+  lib,
   libgcc,
+  stdenv,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/applications/editors/jetbrains/ides/goland.nix b/pkgs/applications/editors/jetbrains/ides/goland.nix
index f528a37485c2..a2343d9d232c 100644
--- a/pkgs/applications/editors/jetbrains/ides/goland.nix
+++ b/pkgs/applications/editors/jetbrains/ides/goland.nix
@@ -1,11 +1,13 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
+  lib,
   libgcc,
+  stdenv,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
index f002653e5e10..70f5da2a517e 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
@@ -1,10 +1,12 @@
 {
+  # keep-sorted start
   fsnotifier,
-  lib,
   jetbrains,
+  lib,
   maven,
   stdenv,
   zlib,
+  # keep-sorted end
 }:
 let
   src = jetbrains.mkJetBrainsSource {
diff --git a/pkgs/applications/editors/jetbrains/ides/idea.nix b/pkgs/applications/editors/jetbrains/ides/idea.nix
index 0efae7bfa7d8..208b9171cdf5 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea.nix
@@ -1,14 +1,16 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
-  maven,
-  zlib,
+  lib,
   lldb,
+  maven,
   musl,
+  stdenv,
+  zlib,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
@@ -59,8 +61,10 @@ jetbrains.mkJetBrainsProduct {
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    # keep-sorted start
     lldb
     musl
+    # keep-sorted end
   ];
 
   # NOTE: meta attrs are used for the Linux desktop entries and may cause rebuilds when changed
diff --git a/pkgs/applications/editors/jetbrains/ides/mps.nix b/pkgs/applications/editors/jetbrains/ides/mps.nix
index acb0e16b1d22..c1227dcfcc55 100644
--- a/pkgs/applications/editors/jetbrains/ides/mps.nix
+++ b/pkgs/applications/editors/jetbrains/ides/mps.nix
@@ -1,11 +1,12 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
-
+  lib,
+  stdenv,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
index 943a9a66ce1c..23b0d0b4ccac 100644
--- a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
@@ -1,11 +1,13 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
+  lib,
   musl,
+  stdenv,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
index b1a8ae9a6080..ff7628853bd8 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
@@ -1,9 +1,11 @@
 {
+  # keep-sorted start
   fsnotifier,
-  lib,
   jetbrains,
-  stdenv,
+  lib,
   python3,
+  stdenv,
+  # keep-sorted end
 }:
 let
   src = jetbrains.mkJetBrainsSource {
@@ -54,9 +56,11 @@ jetbrains.mkJetBrainsProduct {
   productShort = "PyCharm";
 
   nativeBuildInputs = [
+    # keep-sorted start
+    jetbrains.cythonDebugSpeedupsHook
     python3
     python3.pkgs.setuptools
-    jetbrains.cythonDebugSpeedupsHook
+    # keep-sorted end
   ];
 
   # NOTE: meta attrs are used for the Linux desktop entries and may cause rebuilds when changed
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm.nix b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
index 3aee85ae21cd..b47fa3e6fa30 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
@@ -1,12 +1,14 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
+  lib,
   musl,
   python3,
+  stdenv,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
@@ -50,9 +52,11 @@ jetbrains.mkJetBrainsProduct {
       null;
 
   nativeBuildInputs = [
+    # keep-sorted start
+    jetbrains.cythonDebugSpeedupsHook
     python3
     python3.pkgs.setuptools
-    jetbrains.cythonDebugSpeedupsHook
+    # keep-sorted end
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/applications/editors/jetbrains/ides/rider.nix b/pkgs/applications/editors/jetbrains/ides/rider.nix
index 5c352f11e8b4..fcce88fa0ad9 100644
--- a/pkgs/applications/editors/jetbrains/ides/rider.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rider.nix
@@ -1,22 +1,24 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
+  dotnetCorePackages,
+  expat,
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
-  openssl,
-  libxcrypt,
-  lttng-ust_2_12,
-  musl,
+  lib,
   libice,
   libsm,
   libx11,
-  dotnetCorePackages,
   libxcb-keysyms,
-  expat,
+  libxcrypt,
   libxml2,
+  lttng-ust_2_12,
+  musl,
+  openssl,
+  stdenv,
   xz,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
@@ -65,22 +67,28 @@ in
   #       Somebody with a Darwin machine should investigate this.
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
-      openssl
+      # keep-sorted start
+      libxcb-keysyms
       libxcrypt
       lttng-ust_2_12
       musl
-      libxcb-keysyms
+      openssl
+      # keep-sorted end
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch) [
+      # keep-sorted start
       expat
       libxml2
       xz
+      # keep-sorted end
     ];
   extraLdPath = lib.optionals (stdenv.hostPlatform.isLinux) [
+    # keep-sorted start
     # Avalonia dependencies needed for dotMemory
     libice
     libsm
     libx11
+    # keep-sorted end
   ];
 
   # NOTE: meta attrs are used for the Linux desktop entries and may cause rebuilds when changed
@@ -103,6 +111,7 @@ in
   };
 }).overrideAttrs
   (attrs: {
+    # TODO: It is not correct to bundle the .NET in nixpkgs as-is, see https://github.com/NixOS/nixpkgs/issues/489048
     postInstall =
       (attrs.postInstall or "")
       + lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix b/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
index fe15a25f5d5f..5bec5678faea 100644
--- a/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
+++ b/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
@@ -1,11 +1,13 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
+  lib,
   musl,
+  stdenv,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/applications/editors/jetbrains/ides/rust-rover.nix b/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
index 0f9478cd0c0c..36884dd1ec6e 100644
--- a/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
@@ -1,16 +1,18 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
+  expat,
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
-  python3,
-  openssl,
+  lib,
   libxcrypt-legacy,
-  expat,
   libxml2,
+  openssl,
+  python3,
+  stdenv,
   xz,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
@@ -57,14 +59,18 @@ jetbrains.mkJetBrainsProduct {
 
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
-      python3
-      openssl
+      # keep-sorted start
       libxcrypt-legacy
+      openssl
+      python3
+      # keep-sorted end
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch) [
+      # keep-sorted start
       expat
       libxml2
       xz
+      # keep-sorted end
     ];
 
   # NOTE: meta attrs are used for the Linux desktop entries and may cause rebuilds when changed
diff --git a/pkgs/applications/editors/jetbrains/ides/webstorm.nix b/pkgs/applications/editors/jetbrains/ides/webstorm.nix
index 2b984ffdbea3..4129e38dfd24 100644
--- a/pkgs/applications/editors/jetbrains/ides/webstorm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/webstorm.nix
@@ -1,11 +1,13 @@
 {
-  stdenv,
-  lib,
+  # keep-sorted start
   fetchurl,
+  fsnotifier,
   jetbrains,
   jetbrains-libdbm,
-  fsnotifier,
+  lib,
   musl,
+  stdenv,
+  # keep-sorted end
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
index 04c86a5fca4f..1f760b2704e1 100644
--- a/pkgs/applications/editors/jetbrains/plugins/default.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/default.nix
@@ -1,12 +1,14 @@
 {
+  # keep-sorted start
+  autoPatchelfHook,
+  callPackage,
+  darwin,
   fetchurl,
   fetchzip,
+  glib,
   lib,
   stdenv,
-  callPackage,
-  autoPatchelfHook,
-  glib,
-  darwin,
+  # keep-sorted end
 }:
 {
   tests = callPackage ./tests.nix { };
diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
index 2f32829ecf73..3e015a4b1c2f 100644
--- a/pkgs/applications/editors/jetbrains/plugins/tests.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/tests.nix
@@ -1,10 +1,13 @@
 {
+  # keep-sorted start
+  fetchurl,
+  fetchzip,
   jetbrains,
-  symlinkJoin,
   lib,
   runCommand,
-  fetchzip,
-  fetchurl,
+  symlinkJoin,
+  # keep-sorted end
+
   # If not set, all IDEs are tested.
   ide ? null,
 }:
@@ -14,21 +17,23 @@ let
     if ide == null then
       with jetbrains;
       [
+        # keep-sorted start
         clion
         datagrip
         dataspell
         gateway
         goland
-        idea-oss
         idea
+        idea-oss
         mps
         phpstorm
-        pycharm-oss
         pycharm
+        pycharm-oss
         rider
         ruby-mine
         rust-rover
         webstorm
+        # keep-sorted end
       ]
     else
       [ ide ];
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index f8bfd8eaa010..04bb86de6cdd 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -1,23 +1,24 @@
 {
+  # keep-sorted start
+  ant,
+  callPackage,
   fetchFromGitHub,
   fetchurl,
   fetchzip,
-  lib,
-  linkFarm,
-  makeWrapper,
-  runCommand,
-  stdenvNoCC,
-  rustPlatform,
-  callPackage,
-
-  ant,
   fsnotifier,
   glibc,
   jetbrains,
   jetbrains-libdbm,
   kotlin,
+  lib,
+  linkFarm,
+  makeWrapper,
   maven,
   p7zip,
+  runCommand,
+  rustPlatform,
+  stdenvNoCC,
+  # keep-sorted end
 }:
 {
   version,
@@ -77,8 +78,10 @@ let
 
     # Allow static linking
     buildInputs = [
+      # keep-sorted start
       glibc
       glibc.static
+      # keep-sorted end
     ];
   };
 
@@ -90,9 +93,11 @@ let
     inherit src;
     sourceRoot = "${src.name}/platform/jps-bootstrap";
     nativeBuildInputs = [
+      # keep-sorted start
       ant
-      makeWrapper
       jbr
+      makeWrapper
+      # keep-sorted end
     ];
     patches = [ ../patches/kotlinc-path.patch ];
     postPatch = "sed -i 's|KOTLIN_PATH_HERE|${kotlin'}|' src/main/java/org/jetbrains/jpsBootstrap/KotlinCompiler.kt";
@@ -184,9 +189,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   name = "${finalAttrs.pname}-${version}.tar.gz";
   inherit src;
   nativeBuildInputs = [
-    p7zip
+    # keep-sorted start
     jbr
     jps-bootstrap
+    p7zip
+    # keep-sorted end
   ];
   repo = mvnRepo;
 
diff --git a/pkgs/applications/editors/jetbrains/source/jps_repo.nix b/pkgs/applications/editors/jetbrains/source/jps_repo.nix
index 017d519eb420..b49c7174fc34 100644
--- a/pkgs/applications/editors/jetbrains/source/jps_repo.nix
+++ b/pkgs/applications/editors/jetbrains/source/jps_repo.nix
@@ -1,10 +1,11 @@
 {
-  runCommand,
+  # keep-sorted start
   ant,
   jbr,
-
   jpsHash,
+  runCommand,
   src,
+  # keep-sorted end
 }:
 runCommand "jps-bootstrap-repository"
   {
@@ -12,8 +13,10 @@ runCommand "jps-bootstrap-repository"
     outputHashMode = "recursive";
     outputHash = jpsHash;
     nativeBuildInputs = [
+      # keep-sorted start
       ant
       jbr
+      # keep-sorted end
     ];
   }
   ''
