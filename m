From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] openmodelica: v1.25.1 -> v1.26.3
Date: Wed, 25 Mar 2026 18:50:52 +0000
Message-ID: <503463.patch.892fa21d23b9@nixpkgs.nixlore.dev>
In-Reply-To: <503463@nixpkgs.nixlore.dev>
References: <503463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503463/commits/892fa21d23b97692ba8b29e774231bfeb301aa34
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update source to v1.26.3
- Update omlibrary sources
- Add Qt6 detection to qmake.m4
- Define OM_OMEDIT_ENABLE_QTWEBENGINE for Qt6
- Fix bundled TBB enum values for newer clang
- Fix bundled 3rdParty cmake_minimum_required for cmake 4.x
---
 .../openmodelica/mkderivation/default.nix     | 23 ++++++----
 .../openmodelica/mkderivation/src-main.nix    |  5 +--
 .../misc/openmodelica/omcompiler/default.nix  | 13 ++++++
 .../misc/openmodelica/omedit/default.nix      |  5 +++
 .../misc/openmodelica/omlibrary/src-libs.nix  | 42 ++++++++-----------
 5 files changed, 53 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
index 0ea3836936bf..2c336f8cd7bd 100644
--- a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
@@ -61,13 +61,20 @@ let
 
   # Simple to to m4 configuration scripts
   postPatch = ''
-    sed -i '/OM_USE_CCACHE/s|ON|OFF|g' CMakeLists.txt
-    #patch refs to $HOME and patch out the check against MODELICAPATH
-    #these must be done in omc rather than omlibrary since omc contains PackageManagement.mo
-    sed -i OMCompiler/Compiler/Script/PackageManagement.mo -e '
-      s|listMember(userLibraries.*|true then|g
-      s|getInstallationCachePath()|getCachePath()|g
-    '
+      sed -i '/OM_USE_CCACHE/s|ON|OFF|g' CMakeLists.txt
+      #patch refs to $HOME and patch out the check against MODELICAPATH
+      #these must be done in omc rather than omlibrary since omc contains PackageManagement.mo
+      sed -i OMCompiler/Compiler/Script/PackageManagement.mo -e '
+        s|listMember(userLibraries.*|true then|g
+        s|getInstallationCachePath()|getCachePath()|g
+      '
+      # Add Qt6 detection to qmake.m4
+      sed -i ''$(find -name qmake.m4) -e '
+        /grep "Qt version 5"/i\
+    elif "$QMAKE" -v 2>\&1 | grep "Qt version 6"; then\
+      true\
+      QT4BUILD="-DQT4_BUILD:Boolean=OFF"
+      '
   ''
   + lib.optionalString ifDeps ''
     sed -i ''$(find -name omhome.m4) -e 's|if test ! -z "$USINGPRESETBUILDDIR"|if test ! -z "$USINGPRESETBUILDDIR" -a -z "$OMHOME"|'
@@ -121,7 +128,7 @@ stdenv.mkDerivation (
       ;
 
     src = fetchgit (import ./src-main.nix);
-    version = "1.25.1";
+    version = "1.26.3";
 
     nativeBuildInputs = getAttrDef "nativeBuildInputs" [ ] pkg ++ [
       autoconf
diff --git a/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix b/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix
index 169c0f51dfe9..3ce76ab71287 100644
--- a/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix
+++ b/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix
@@ -1,7 +1,6 @@
 {
   url = "https://github.com/OpenModelica/OpenModelica/";
-  rev = "66757f39f530bc032d5c1a71c105bd568207444a";
-  sha256 = "1b6nbakh5iyasc068bkd6k8crwbpvl84rah64gr0b16vh9yppgyn";
+  rev = "a5fe1bbd228501a9fd4c9b427ec332963ca57388";
+  sha256 = "09lm9ry227xbw27cvddhsb3xxab2smzyysdb53wcl7knq6y3rrhs";
   fetchSubmodules = true;
 }
-# Update with: nix shell -f ./nixpkgs/default.nix nix-prefetch-git -c nix-prefetch-git 'https://github.com/OpenModelica/OpenModelica/' 'v1.22.3' --fetch-submodules
diff --git a/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix b/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
index 40acff94bf1c..0f94b409459a 100644
--- a/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
@@ -65,8 +65,21 @@ mkOpenModelicaDerivation (
           ./OMCompiler/3rdParty/libzmq/CMakeLists.txt
       # Fixes https://github.com/OpenModelica/OpenModelica/issues/10982
       sed -i 's|@BOOSTHOME@|${boost.dev}/include|g' $(find ./OMCompiler -name 'Makefile*')
+
+      # Bundled TBB uses enum values outside valid range, rejected by newer clang.
+      # Add the internal values directly to the enum and alias binding_required to bound.
+      sed -i OMCompiler/3rdParty/tbb/include/tbb/task.h -e '
+        s/        bound/        bound, binding_completed, detached, dying/
+        /static const kind_type binding_required/s|kind_type(bound+1)|binding_completed|
+        /static const kind_type binding_completed/d
+        /static const kind_type detached/d
+        /static const kind_type dying/d
+      '
     '';
 
+    # Bundled 3rdParty CMakeLists use old cmake_minimum_required incompatible with cmake 4.x
+    env.CMAKE_POLICY_VERSION_MINIMUM = "3.5";
+
     env.CFLAGS = toString [
       "-Wno-error=dynamic-exception-spec"
       "-Wno-error=implicit-function-declaration"
diff --git a/pkgs/applications/science/misc/openmodelica/omedit/default.nix b/pkgs/applications/science/misc/openmodelica/omedit/default.nix
index 0bbf03d699d5..54a502ff41b5 100644
--- a/pkgs/applications/science/misc/openmodelica/omedit/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omedit/default.nix
@@ -40,6 +40,11 @@ mkOpenModelicaDerivation {
   postPatch = ''
     sed -i ''$(find -name qmake.m4) -e '/^\s*LRELEASE=/ s|LRELEASE=.*$|LRELEASE=${lib.getDev qttools}/bin/lrelease|'
 
+    # Define OM_OMEDIT_ENABLE_QTWEBENGINE for Qt6 (uses WebEngine instead of WebKit)
+    sed -i OMEdit/OMEdit.config.pre.pri -e '
+      s|DEFINES += OM_HAVE_PTHREADS|DEFINES += OM_HAVE_PTHREADS OM_OMEDIT_ENABLE_QTWEBENGINE|
+    '
+
     # here, the build system seems to assume that the current OPENMODELICAHOME is a subdirectory of the source
     # directory. Our packaging of Openmodelica breaks this assumption, so point OMEditLIB.pro towards the correct
     # source dir.
diff --git a/pkgs/applications/science/misc/openmodelica/omlibrary/src-libs.nix b/pkgs/applications/science/misc/openmodelica/omlibrary/src-libs.nix
index ee24090b0ff3..49ac034bb7bb 100644
--- a/pkgs/applications/science/misc/openmodelica/omlibrary/src-libs.nix
+++ b/pkgs/applications/science/misc/openmodelica/omlibrary/src-libs.nix
@@ -30,15 +30,9 @@
     stripRoot = true;
   }
   {
-    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/34fe8cf3c7127ae09ca5f41e26b48fb6044e1e34.zip";
-    sha256 = "18kgc83dwgv6gcbpnp51swsylqyhq6ghviflw615d9939w3m1wr5";
-    folderName = "OpenModelica-ModelicaStandardLibrary-34fe8cf3c7127ae09ca5f41e26b48fb6044e1e34";
-    stripRoot = true;
-  }
-  {
-    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/74d056ef1b4a89463408ba70fc4ea4db83a6296f.zip";
-    sha256 = "0pnkw5xaq6kz1ixyas4gjmiw84qs6l9wa3g4s2lb5jc36clf1f10";
-    folderName = "OpenModelica-ModelicaStandardLibrary-74d056ef1b4a89463408ba70fc4ea4db83a6296f";
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/7a4bf7de77a3986e8eb1e88cbb515d646f78f834.zip";
+    sha256 = "079bypl4rlcl267amwnxki34kddjhijf2izm45i3nrqimbpnydnq";
+    folderName = "OpenModelica-ModelicaStandardLibrary-7a4bf7de77a3986e8eb1e88cbb515d646f78f834";
     stripRoot = true;
   }
   {
@@ -54,21 +48,21 @@
     stripRoot = true;
   }
   {
-    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/c1feaafc23b4a122d20966109d76efd4f8853c58.zip";
-    sha256 = "0b4v0nm7ssa54lpw6lvva9c6apqggr8r4rb1yc97v8y5an2a821s";
-    folderName = "OpenModelica-ModelicaStandardLibrary-c1feaafc23b4a122d20966109d76efd4f8853c58";
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/96032134c36668898e1693e69bd9f81aa38de3dd.zip";
+    sha256 = "1zr2mf8hmgkcp5jdz41v2y4b3jz9ck9ay8j0qf86f9wm8rz0cg2q";
+    folderName = "OpenModelica-ModelicaStandardLibrary-96032134c36668898e1693e69bd9f81aa38de3dd";
     stripRoot = true;
   }
   {
-    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/e68d7a0317c565ee00c1b8d44c527979ea0304bf.zip";
-    sha256 = "0dsw2vm1s158vnyrjwsql19gjr9xz5yky9fxxl0m1v0b5p9i43wi";
-    folderName = "OpenModelica-ModelicaStandardLibrary-e68d7a0317c565ee00c1b8d44c527979ea0304bf";
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/c1feaafc23b4a122d20966109d76efd4f8853c58.zip";
+    sha256 = "0b4v0nm7ssa54lpw6lvva9c6apqggr8r4rb1yc97v8y5an2a821s";
+    folderName = "OpenModelica-ModelicaStandardLibrary-c1feaafc23b4a122d20966109d76efd4f8853c58";
     stripRoot = true;
   }
   {
-    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/fad7348c3ee4dae4cf0d762e3153c1336f4e0878.zip";
-    sha256 = "0x0wd1cbdkxkxs3sy7xz7rsi3d6nl6n2jzrg6pnp8jfhi27hm2az";
-    folderName = "OpenModelica-ModelicaStandardLibrary-fad7348c3ee4dae4cf0d762e3153c1336f4e0878";
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/efd981a1176f124938d6d6759f7c09e0fbf55ddf.zip";
+    sha256 = "0npyk4vrl4rc66nblg1xdxldyipzbqv1ji9q5fa9shxz8ics84pp";
+    folderName = "OpenModelica-ModelicaStandardLibrary-efd981a1176f124938d6d6759f7c09e0fbf55ddf";
     stripRoot = true;
   }
   {
@@ -78,9 +72,9 @@
     stripRoot = true;
   }
   {
-    url = "https://github.com/casella/ThermoPower/archive/133554afb8e79a959eeea0b6cddf811f87d681f5.zip";
-    sha256 = "00alccgmhvggc7srrd1jpr84syj7la9jwbfqw1zs248s6gsxyvdf";
-    folderName = "ThermoPower-133554afb8e79a959eeea0b6cddf811f87d681f5";
+    url = "https://github.com/casella/ThermoPower/archive/e2b011ac7fd90f9cf5771f29f1aefa160550b6ee.zip";
+    sha256 = "0paqg3bbyiaqq9jgf6m3xdgpm9wxm2295g3c5vcmbi70yh7s9l4z";
+    folderName = "ThermoPower-e2b011ac7fd90f9cf5771f29f1aefa160550b6ee";
     stripRoot = true;
   }
   {
@@ -102,9 +96,9 @@
     stripRoot = true;
   }
   {
-    url = "https://github.com/modelica/Modelica-Compliance/archive/8a91e75d8a26acc4de30fc0e5d5e9db83c970bd6.zip";
-    sha256 = "1cym1wlgsvfrryq8zqzzrgs4wam1l7pc20q07hk3d615nhq21lg6";
-    folderName = "Modelica-Compliance-8a91e75d8a26acc4de30fc0e5d5e9db83c970bd6";
+    url = "https://github.com/modelica/Modelica-Compliance/archive/f5a011e42b01e26ed85e32fb2a7a41e4cb260bf9.zip";
+    sha256 = "07qx69jwmdl3psk1rsx20h7w7v36smgmn6xjvd9bc265b47wb96m";
+    folderName = "Modelica-Compliance-f5a011e42b01e26ed85e32fb2a7a41e4cb260bf9";
     stripRoot = true;
   }
   {
