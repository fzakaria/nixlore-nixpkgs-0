From: =?utf-8?q?Marco_K=C3=B6pcke?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] jetbrains.*: sort parameters and inputs alphabetically
Date: Tue, 11 Aug 2026 06:53:55 +0000
Message-ID: <551369.patch.c1b18fadb09b@nixpkgs.nixlore.dev>
In-Reply-To: <551369@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369/commits/c1b18fadb09bc1edf608e641cccf822d7f593e56
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/builder/default.nix     |  2 +-
 .../editors/jetbrains/builder/linux.nix       | 65 +++++++++----------
 .../editors/jetbrains/default.nix             |  6 +-
 .../editors/jetbrains/hooks/shared-libs.nix   |  2 +-
 .../editors/jetbrains/plugins/default.nix     |  8 +--
 .../editors/jetbrains/plugins/tests.nix       | 12 ++--
 .../editors/jetbrains/source/build.nix        | 21 +++---
 .../editors/jetbrains/source/jps_repo.nix     |  3 +-
 pkgs/by-name/cl/clion/package.nix             | 18 ++---
 pkgs/by-name/da/datagrip/package.nix          |  9 ++-
 pkgs/by-name/da/dataspell/package.nix         | 10 +--
 pkgs/by-name/go/goland/package.nix            |  8 +--
 pkgs/by-name/id/idea/package.nix              | 12 ++--
 pkgs/by-name/je/jetbrains-gateway/package.nix |  8 +--
 pkgs/by-name/je/jetbrains-mps/package.nix     |  9 ++-
 pkgs/by-name/ph/phpstorm/package.nix          |  8 +--
 pkgs/by-name/py/pycharm-oss/package.nix       |  2 +-
 pkgs/by-name/py/pycharm/package.nix           | 21 +++---
 pkgs/by-name/ri/rider/package.nix             | 25 +++----
 pkgs/by-name/ru/ruby-mine/package.nix         |  8 +--
 pkgs/by-name/ru/rust-rover/package.nix        | 18 ++---
 pkgs/by-name/we/webstorm/package.nix          |  8 +--
 22 files changed, 135 insertions(+), 148 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
index f9af1e8268a4..a2ef485a7283 100644
--- a/pkgs/applications/editors/jetbrains/builder/default.nix
+++ b/pkgs/applications/editors/jetbrains/builder/default.nix
@@ -1,9 +1,9 @@
 # Builder for JetBrains IDEs (`mkJetBrainsProduct`)
 
 {
+  callPackage,
   lib,
   stdenv,
-  callPackage,
 
   vmopts ? null,
 }:
diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
index 8e2b738514ee..91e22cbe3c71 100644
--- a/pkgs/applications/editors/jetbrains/builder/linux.nix
+++ b/pkgs/applications/editors/jetbrains/builder/linux.nix
@@ -1,37 +1,26 @@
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
   libgbm,
+  libGL,
+  libnotify,
+  libsecret,
+  libx11,
   libxcb,
   libxcomposite,
   libxdamage,
@@ -39,9 +28,18 @@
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
 
   vmopts ? null,
   excludeDrvArgNames,
@@ -96,12 +94,6 @@ lib.extendMkDerivation {
       inherit desktopItem vmoptsIDE vmoptsFile;
 
       buildInputs = buildInputs ++ [
-        stdenv.cc.cc
-        fontconfig
-        libGL
-        libx11
-        # required for the bundled jcef-plugin
-        udev
         alsa-lib
         at-spi2-atk
         at-spi2-core
@@ -109,7 +101,10 @@ lib.extendMkDerivation {
         cairo
         cups
         dbus
+        fontconfig
         libgbm
+        libGL
+        libx11
         libxcb
         libxcomposite
         libxdamage
@@ -120,13 +115,15 @@ lib.extendMkDerivation {
         nspr
         nss
         pango
+        stdenv.cc.cc
+        udev
       ];
 
       nativeBuildInputs = nativeBuildInputs ++ [
+        autoPatchelfHook
         makeWrapper
         patchelf
         unzip
-        autoPatchelfHook
       ];
 
       postPatch = ''
@@ -161,11 +158,9 @@ lib.extendMkDerivation {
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
@@ -199,11 +194,11 @@ lib.extendMkDerivation {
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
index fbdf8c0f7c82..890b28a05d5b 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -18,11 +18,9 @@
   # for the aliases below
   warnAlias,
 
-  lib,
-  config,
   callPackage,
-
-  jetbrains,
+  config,
+  lib,
 
   vmopts ? null,
 }:
diff --git a/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix b/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
index 9d5f66bafc17..9adbdb03d4ad 100644
--- a/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
+++ b/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
@@ -1,8 +1,8 @@
 {
   lib,
-  stdenv,
   makeSetupHook,
   patchelf,
+  stdenv,
 }:
 makeSetupHook
   {
diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
index 04c86a5fca4f..b8ea4ab2641c 100644
--- a/pkgs/applications/editors/jetbrains/plugins/default.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/default.nix
@@ -1,12 +1,12 @@
 {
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
 }:
 {
   tests = callPackage ./tests.nix { };
diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
index fb05b37b2938..c7bee4a928ef 100644
--- a/pkgs/applications/editors/jetbrains/plugins/tests.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/tests.nix
@@ -2,24 +2,24 @@
   clion,
   datagrip,
   dataspell,
+  fetchurl,
+  fetchzip,
   goland,
   idea-oss,
   idea,
-  jetbrains,
   jetbrains-gateway,
   jetbrains-mps,
+  jetbrains,
+  lib,
   phpstorm,
   pycharm-oss,
   pycharm,
   rider,
   ruby-mine,
+  runCommand,
   rust-rover,
-  webstorm,
   symlinkJoin,
-  lib,
-  runCommand,
-  fetchzip,
-  fetchurl,
+  webstorm,
   # If not set, all IDEs are tested.
   ide ? null,
 }:
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index f8bfd8eaa010..cab54ba8a33f 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -1,23 +1,22 @@
 {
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
-  jetbrains,
   jetbrains-libdbm,
+  jetbrains,
   kotlin,
+  lib,
+  linkFarm,
+  makeWrapper,
   maven,
   p7zip,
+  runCommand,
+  rustPlatform,
+  stdenvNoCC,
 }:
 {
   version,
@@ -184,9 +183,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   name = "${finalAttrs.pname}-${version}.tar.gz";
   inherit src;
   nativeBuildInputs = [
-    p7zip
     jbr
     jps-bootstrap
+    p7zip
   ];
   repo = mvnRepo;
 
diff --git a/pkgs/applications/editors/jetbrains/source/jps_repo.nix b/pkgs/applications/editors/jetbrains/source/jps_repo.nix
index 017d519eb420..2690a91dfffb 100644
--- a/pkgs/applications/editors/jetbrains/source/jps_repo.nix
+++ b/pkgs/applications/editors/jetbrains/source/jps_repo.nix
@@ -1,9 +1,8 @@
 {
-  runCommand,
   ant,
   jbr,
-
   jpsHash,
+  runCommand,
   src,
 }:
 runCommand "jps-bootstrap-repository"
diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
index 9ccd2782b271..97aa7cfd47a2 100644
--- a/pkgs/by-name/cl/clion/package.nix
+++ b/pkgs/by-name/cl/clion/package.nix
@@ -1,18 +1,18 @@
 {
-  stdenv,
-  lib,
+  dotnetCorePackages,
+  expat,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
-  dotnetCorePackages,
-  python3,
-  openssl,
+  jetbrains-libdbm,
+  jetbrains,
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
 }:
 let
diff --git a/pkgs/by-name/da/datagrip/package.nix b/pkgs/by-name/da/datagrip/package.nix
index 36664691632f..3098631e6e02 100644
--- a/pkgs/by-name/da/datagrip/package.nix
+++ b/pkgs/by-name/da/datagrip/package.nix
@@ -1,11 +1,10 @@
 {
-  stdenv,
-  lib,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
-
+  jetbrains-libdbm,
+  jetbrains,
+  lib,
+  stdenv,
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/by-name/da/dataspell/package.nix b/pkgs/by-name/da/dataspell/package.nix
index 148b9f88d04e..d8577bd3b8c4 100644
--- a/pkgs/by-name/da/dataspell/package.nix
+++ b/pkgs/by-name/da/dataspell/package.nix
@@ -1,13 +1,13 @@
 {
-  stdenv,
-  lib,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
+  jetbrains-libdbm,
+  jetbrains,
+  lib,
   libgcc,
-  runCommand,
   R,
+  runCommand,
+  stdenv,
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/by-name/go/goland/package.nix b/pkgs/by-name/go/goland/package.nix
index 7c99484986dc..a18d5fe8c99b 100644
--- a/pkgs/by-name/go/goland/package.nix
+++ b/pkgs/by-name/go/goland/package.nix
@@ -1,11 +1,11 @@
 {
-  stdenv,
-  lib,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
+  jetbrains-libdbm,
+  jetbrains,
+  lib,
   libgcc,
+  stdenv,
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/by-name/id/idea/package.nix b/pkgs/by-name/id/idea/package.nix
index b263e8876425..4f51607eb208 100644
--- a/pkgs/by-name/id/idea/package.nix
+++ b/pkgs/by-name/id/idea/package.nix
@@ -1,14 +1,14 @@
 {
-  stdenv,
-  lib,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
-  maven,
-  zlib,
+  jetbrains-libdbm,
+  jetbrains,
+  lib,
   lldb,
+  maven,
   musl,
+  stdenv,
+  zlib,
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/by-name/je/jetbrains-gateway/package.nix b/pkgs/by-name/je/jetbrains-gateway/package.nix
index b810ebbf5fb4..246e14df21c9 100644
--- a/pkgs/by-name/je/jetbrains-gateway/package.nix
+++ b/pkgs/by-name/je/jetbrains-gateway/package.nix
@@ -1,11 +1,11 @@
 {
-  stdenv,
-  lib,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
+  jetbrains-libdbm,
+  jetbrains,
+  lib,
   libgcc,
+  stdenv,
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/by-name/je/jetbrains-mps/package.nix b/pkgs/by-name/je/jetbrains-mps/package.nix
index 6d26749fe44e..332684b28c09 100644
--- a/pkgs/by-name/je/jetbrains-mps/package.nix
+++ b/pkgs/by-name/je/jetbrains-mps/package.nix
@@ -1,11 +1,10 @@
 {
-  stdenv,
-  lib,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
-
+  jetbrains-libdbm,
+  jetbrains,
+  lib,
+  stdenv,
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/by-name/ph/phpstorm/package.nix b/pkgs/by-name/ph/phpstorm/package.nix
index 4ab605ec49bf..4fa5593ffcf4 100644
--- a/pkgs/by-name/ph/phpstorm/package.nix
+++ b/pkgs/by-name/ph/phpstorm/package.nix
@@ -1,11 +1,11 @@
 {
-  stdenv,
-  lib,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
+  jetbrains-libdbm,
+  jetbrains,
+  lib,
   musl,
+  stdenv,
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/by-name/py/pycharm-oss/package.nix b/pkgs/by-name/py/pycharm-oss/package.nix
index 7a61ebf01f72..846947c651bc 100644
--- a/pkgs/by-name/py/pycharm-oss/package.nix
+++ b/pkgs/by-name/py/pycharm-oss/package.nix
@@ -1,7 +1,7 @@
 {
   fsnotifier,
-  lib,
   jetbrains,
+  lib,
   pycharm,
 }:
 let
diff --git a/pkgs/by-name/py/pycharm/package.nix b/pkgs/by-name/py/pycharm/package.nix
index 7fcc195e6b40..8687d376af21 100644
--- a/pkgs/by-name/py/pycharm/package.nix
+++ b/pkgs/by-name/py/pycharm/package.nix
@@ -1,24 +1,21 @@
 {
-  stdenv,
-  lib,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
-  python3,
+  jetbrains-libdbm,
+  jetbrains,
+  lib,
   musl,
+  python3,
+  stdenv,
 }:
 let
   pycharm-overrides = (
     finalAttrs: previousAttrs:
     lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      buildInputs =
-        with python3.pkgs;
-        (previousAttrs.buildInputs or [ ])
-        ++ [
-          python3
-          setuptools
-        ];
+      buildInputs = (previousAttrs.buildInputs or [ ]) ++ [
+        python3
+        python3.pkgs.setuptools
+      ];
       preInstall = ''
         echo "compiling cython debug speedups"
         if [[ -d plugins/python-ce ]]; then
diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
index 7433b2d221ce..ae537c9114e7 100644
--- a/pkgs/by-name/ri/rider/package.nix
+++ b/pkgs/by-name/ri/rider/package.nix
@@ -1,21 +1,21 @@
 {
-  stdenv,
-  lib,
+  dotnetCorePackages,
+  expat,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
-  openssl,
-  libxcrypt,
-  lttng-ust_2_12,
-  musl,
+  jetbrains-libdbm,
+  jetbrains,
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
 }:
 let
@@ -60,11 +60,11 @@ in
   #       Somebody with a Darwin machine should investigate this.
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
-      openssl
+      libxcb-keysyms
       libxcrypt
       lttng-ust_2_12
       musl
-      libxcb-keysyms
+      openssl
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch) [
       expat
@@ -98,6 +98,7 @@ in
   };
 }).overrideAttrs
   (attrs: {
+    # TODO: It is not correct to bundle the .NET in nixpkgs as-is, see https://github.com/NixOS/nixpkgs/issues/489048
     postInstall =
       (attrs.postInstall or "")
       + lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/by-name/ru/ruby-mine/package.nix b/pkgs/by-name/ru/ruby-mine/package.nix
index 7e9e8ee49c28..43176a12d43c 100644
--- a/pkgs/by-name/ru/ruby-mine/package.nix
+++ b/pkgs/by-name/ru/ruby-mine/package.nix
@@ -1,11 +1,11 @@
 {
-  stdenv,
-  lib,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
+  jetbrains-libdbm,
+  jetbrains,
+  lib,
   musl,
+  stdenv,
 }:
 let
   system = stdenv.hostPlatform.system;
diff --git a/pkgs/by-name/ru/rust-rover/package.nix b/pkgs/by-name/ru/rust-rover/package.nix
index a0daf5f9b7ff..8e3b220d4eea 100644
--- a/pkgs/by-name/ru/rust-rover/package.nix
+++ b/pkgs/by-name/ru/rust-rover/package.nix
@@ -1,15 +1,15 @@
 {
-  stdenv,
-  lib,
+  expat,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
-  python3,
-  openssl,
+  jetbrains-libdbm,
+  jetbrains,
+  lib,
   libxcrypt-legacy,
-  expat,
   libxml2,
+  openssl,
+  python3,
+  stdenv,
   xz,
 }:
 let
@@ -52,9 +52,9 @@ jetbrains.mkJetBrainsProduct {
 
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
-      python3
-      openssl
       libxcrypt-legacy
+      openssl
+      python3
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch) [
       expat
diff --git a/pkgs/by-name/we/webstorm/package.nix b/pkgs/by-name/we/webstorm/package.nix
index 822ec33b9773..3f2c3853129f 100644
--- a/pkgs/by-name/we/webstorm/package.nix
+++ b/pkgs/by-name/we/webstorm/package.nix
@@ -1,11 +1,11 @@
 {
-  stdenv,
-  lib,
   fetchurl,
-  jetbrains,
-  jetbrains-libdbm,
   fsnotifier,
+  jetbrains-libdbm,
+  jetbrains,
+  lib,
   musl,
+  stdenv,
 }:
 let
   system = stdenv.hostPlatform.system;
