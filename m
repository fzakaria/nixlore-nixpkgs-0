From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] cmake: drop `fixCmakeFiles` hook
Date: Thu, 11 Sep 2025 19:52:28 +0000
Message-ID: <442167.patch.c9f171a0bb5c@nixpkgs.nixlore.dev>
In-Reply-To: <442167@nixpkgs.nixlore.dev>
References: <442167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442167/commits/c9f171a0bb5cb388518563892566e1f676586403
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regularly broke things – as can be seen from the number
of packages that were opting out of it – while providing only a
dubious and partial benefit to purity that other build systems did
not “enjoy”.

It has become associated with Darwin, but was actually introduced
in 2007 as part of 67d41efde183d84f967e350e3e75d8f8dedd165d,
a work‐in‐progress commit for KDE 4 that introduced the CMake
setup hook. It has haunted us ever since, and will presumably become
even better at doing so now that it is a dead ghost.

Of course, it is possible and even likely that more impure paths will
leak into Darwin builds from third‐party CMake modules included
in packages. However, considering it already disregarded many of the
most common macOS system paths, it will be better overall to address
these in a targeted manner than dealing with the effects of this
brute‐force hook. In the long run, a good sandbox is going to be
the solution for reliable build reproducibility on the platform.
---
 pkgs/applications/audio/munt/libmt32emu.nix        |  2 --
 pkgs/applications/audio/munt/mt32emu-qt.nix        |  2 --
 pkgs/applications/audio/munt/mt32emu-smf2wav.nix   |  2 --
 .../emulators/libretro/cores/citra.nix             |  4 ----
 .../networking/sniffers/wireshark/default.nix      |  1 -
 pkgs/by-name/cm/cmake/setup-hook.sh                | 14 --------------
 pkgs/by-name/dn/dnf5/package.nix                   |  2 --
 pkgs/by-name/dy/dynarmic/package.nix               |  4 ----
 pkgs/by-name/ed/edgetx/package.nix                 |  3 ---
 pkgs/by-name/fo/foundationdb/package.nix           |  1 -
 pkgs/by-name/is/ispc/package.nix                   |  2 --
 pkgs/by-name/li/liboqs/package.nix                 |  2 --
 pkgs/by-name/mi/miracle-wm/package.nix             |  3 ---
 pkgs/by-name/mi/miriway/package.nix                |  3 ---
 pkgs/by-name/mo/mozillavpn/package.nix             |  1 -
 pkgs/by-name/ne/neovim-unwrapped/package.nix       |  2 --
 pkgs/by-name/tv/tvm/package.nix                    |  6 ------
 .../compilers/swift/compiler/default.nix           |  6 ------
 pkgs/development/libraries/irrlicht/mac.nix        |  1 -
 pkgs/kde/lib/mk-kde-derivation.nix                 |  1 -
 20 files changed, 62 deletions(-)

diff --git a/pkgs/applications/audio/munt/libmt32emu.nix b/pkgs/applications/audio/munt/libmt32emu.nix
index 7015d978d394..6d42712f4c8c 100644
--- a/pkgs/applications/audio/munt/libmt32emu.nix
+++ b/pkgs/applications/audio/munt/libmt32emu.nix
@@ -25,8 +25,6 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
-  dontFixCmake = true;
-
   cmakeFlags = [
     "-Dmunt_WITH_MT32EMU_SMF2WAV=OFF"
     "-Dmunt_WITH_MT32EMU_QT=OFF"
diff --git a/pkgs/applications/audio/munt/mt32emu-qt.nix b/pkgs/applications/audio/munt/mt32emu-qt.nix
index eb6e9aabd7d4..ca2d22cc8071 100644
--- a/pkgs/applications/audio/munt/mt32emu-qt.nix
+++ b/pkgs/applications/audio/munt/mt32emu-qt.nix
@@ -50,8 +50,6 @@ mkDerivation rec {
   ]
   ++ lib.optional withJack libjack2;
 
-  dontFixCmake = true;
-
   cmakeFlags = [
     "-Dmt32emu-qt_USE_PULSEAUDIO_DYNAMIC_LOADING=OFF"
     "-Dmunt_WITH_MT32EMU_QT=ON"
diff --git a/pkgs/applications/audio/munt/mt32emu-smf2wav.nix b/pkgs/applications/audio/munt/mt32emu-smf2wav.nix
index 0b1010be1893..a32c76f77ba2 100644
--- a/pkgs/applications/audio/munt/mt32emu-smf2wav.nix
+++ b/pkgs/applications/audio/munt/mt32emu-smf2wav.nix
@@ -26,8 +26,6 @@ stdenv.mkDerivation rec {
     sed -i -e '/add_subdirectory(mt32emu)/d' CMakeLists.txt
   '';
 
-  dontFixCmake = true;
-
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/applications/emulators/libretro/cores/citra.nix b/pkgs/applications/emulators/libretro/cores/citra.nix
index 420a7bc2c1d4..2b65552f8e2a 100644
--- a/pkgs/applications/emulators/libretro/cores/citra.nix
+++ b/pkgs/applications/emulators/libretro/cores/citra.nix
@@ -29,10 +29,6 @@ mkLibretroCore {
 
   extraNativeBuildInputs = [ cmake ];
 
-  # This changes `ir/opt` to `ir/var/empty` in `externals/dynarmic/src/dynarmic/CMakeLists.txt`
-  # making the build fail, as that path does not exist
-  dontFixCmake = true;
-
   # https://github.com/libretro/citra/blob/a31aff7e1a3a66f525b9ea61633d2c5e5b0c8b31/.gitlab-ci.yml#L6
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_TESTS" false)
diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index 2da08bfa6c25..a030ed2c47fe 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -164,7 +164,6 @@ stdenv.mkDerivation rec {
   # Avoid referencing -dev paths because of debug assertions.
   env.NIX_CFLAGS_COMPILE = toString [ "-DQT_NO_DEBUG" ];
 
-  dontFixCmake = true;
   dontWrapGApps = true;
 
   shellHook = ''
diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index ea2d3d2a45bb..5e84594934f4 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -4,16 +4,6 @@ addCMakeParams() {
     addToSearchPath NIXPKGS_CMAKE_PREFIX_PATH $1
 }
 
-fixCmakeFiles() {
-    # Replace occurences of /usr and /opt by /var/empty.
-    echo "fixing cmake files..."
-    find "$1" -type f \( -name "*.cmake" -o -name "*.cmake.in" -o -name CMakeLists.txt \) -print |
-        while read fn; do
-            sed -e 's^/usr\([ /]\|$\)^/var/empty\1^g' -e 's^/opt\([ /]\|$\)^/var/empty\1^g' < "$fn" > "$fn.tmp"
-            mv "$fn.tmp" "$fn"
-        done
-}
-
 cmakeConfigurePhase() {
     runHook preConfigure
 
@@ -25,10 +15,6 @@ cmakeConfigurePhase() {
         export CTEST_PARALLEL_LEVEL=$NIX_BUILD_CORES
     fi
 
-    if [ -z "${dontFixCmake-}" ]; then
-        fixCmakeFiles .
-    fi
-
     if [ -z "${dontUseCmakeBuildDir-}" ]; then
         mkdir -p "$cmakeBuildDir"
         cd "$cmakeBuildDir"
diff --git a/pkgs/by-name/dn/dnf5/package.nix b/pkgs/by-name/dn/dnf5/package.nix
index 414f8dcf8d5b..77e4458d1073 100644
--- a/pkgs/by-name/dn/dnf5/package.nix
+++ b/pkgs/by-name/dn/dnf5/package.nix
@@ -113,8 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/etc/bash_completion.d" "$out/etc/bash_completion.d"
   '';
 
-  dontFixCmake = true;
-
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
   preVersionCheck = ''
diff --git a/pkgs/by-name/dy/dynarmic/package.nix b/pkgs/by-name/dy/dynarmic/package.nix
index 446cd544b346..800e38b15588 100644
--- a/pkgs/by-name/dy/dynarmic/package.nix
+++ b/pkgs/by-name/dy/dynarmic/package.nix
@@ -110,10 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
     oaknut
   ];
 
-  # This changes `ir/opt` to `ir/var/empty` in `CMakeLists.txt`
-  # making the build fail, as that path does not exist
-  dontFixCmake = true;
-
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "DYNARMIC_TESTS" finalAttrs.finalPackage.doCheck)
diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index 42dd8342713b..4cb6662c086c 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -114,15 +114,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   dontUseCmakeConfigure = true;
-  # We invoke cmakeConfigurePhase multiple times, but only need this once.
-  dontFixCmake = true;
   inherit targetsToBuild;
   __structuredAttrs = true; # To pass targetsToBuild as an array.
 
   configurePhase = ''
     runHook preConfigure
     prependToVar cmakeFlags "-GNinja"
-    fixCmakeFiles .
     runHook postConfigure
   '';
 
diff --git a/pkgs/by-name/fo/foundationdb/package.nix b/pkgs/by-name/fo/foundationdb/package.nix
index f50a90e98a74..4e7b7ee201ab 100644
--- a/pkgs/by-name/fo/foundationdb/package.nix
+++ b/pkgs/by-name/fo/foundationdb/package.nix
@@ -94,7 +94,6 @@ stdenv.mkDerivation rec {
   ];
 
   separateDebugInfo = true;
-  dontFixCmake = true;
 
   cmakeFlags = [
     "-DFDB_RELEASE=TRUE"
diff --git a/pkgs/by-name/is/ispc/package.nix b/pkgs/by-name/is/ispc/package.nix
index 21480aae4f56..1988fa8e3c24 100644
--- a/pkgs/by-name/is/ispc/package.nix
+++ b/pkgs/by-name/is/ispc/package.nix
@@ -23,8 +23,6 @@ stdenv.mkDerivation rec {
   pname = "ispc";
   version = "1.28.1";
 
-  dontFixCmake = true; # https://github.com/NixOS/nixpkgs/pull/232522#issuecomment-2133803566
-
   src = fetchFromGitHub {
     owner = "ispc";
     repo = "ispc";
diff --git a/pkgs/by-name/li/liboqs/package.nix b/pkgs/by-name/li/liboqs/package.nix
index c00c819de528..c317887a65b9 100644
--- a/pkgs/by-name/li/liboqs/package.nix
+++ b/pkgs/by-name/li/liboqs/package.nix
@@ -40,8 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DOQS_BUILD_ONLY_LIB=ON"
   ];
 
-  dontFixCmake = true; # fix CMake file will give an error
-
   outputs = [
     "out"
     "dev"
diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
index 6bd6597c3800..c9deb67a14d0 100644
--- a/pkgs/by-name/mi/miracle-wm/package.nix
+++ b/pkgs/by-name/mi/miracle-wm/package.nix
@@ -52,9 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  # Source has a path "session/usr/local/...", don't break references to that
-  dontFixCmake = true;
-
   nativeBuildInputs = [
     cmake
     makeWrapper
diff --git a/pkgs/by-name/mi/miriway/package.nix b/pkgs/by-name/mi/miriway/package.nix
index d99f1ca2ccaf..486c8bd30eec 100644
--- a/pkgs/by-name/mi/miriway/package.nix
+++ b/pkgs/by-name/mi/miriway/package.nix
@@ -31,9 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  # Source has a path "systemd/usr/{libexec,lib}/...", don't break references to that
-  dontFixCmake = true;
-
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
index 9b8bf69fa8a2..983e580f6a93 100644
--- a/pkgs/by-name/mo/mozillavpn/package.nix
+++ b/pkgs/by-name/mo/mozillavpn/package.nix
@@ -99,7 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DQT_LUPDATE_EXECUTABLE=${qt6.qttools.dev}/bin/lupdate"
     "-DQT_LRELEASE_EXECUTABLE=${qt6.qttools.dev}/bin/lrelease"
   ];
-  dontFixCmake = true;
 
   qtWrapperArgs = [
     "--prefix"
diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 9c95572eac35..70c752f15ded 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -113,8 +113,6 @@ stdenv.mkDerivation (
       ./system_rplugin_manifest.patch
     ];
 
-    dontFixCmake = true;
-
     inherit lua;
     treesitter-parsers =
       treesitter-parsers
diff --git a/pkgs/by-name/tv/tvm/package.nix b/pkgs/by-name/tv/tvm/package.nix
index e4e94deb3170..29bdd9ae8902 100644
--- a/pkgs/by-name/tv/tvm/package.nix
+++ b/pkgs/by-name/tv/tvm/package.nix
@@ -18,12 +18,6 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  # TVM CMake build uses some sources in the project's ./src/target/opt/
-  # directory which errneously gets mangled by the eager `fixCmakeFiles`
-  # function in Nix's CMake setup-hook.sh to ./src/target/var/empty/,
-  # which then breaks the build. Toggling this flag instructs Nix to
-  # not mangle the legitimate use of the opt/ folder.
-  dontFixCmake = true;
 
   meta = with lib; {
     homepage = "https://tvm.apache.org/";
diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 5a9b1f54ac82..25d7f37c4089 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -290,8 +290,6 @@ stdenv.mkDerivation {
     done
   '';
 
-  # We invoke cmakeConfigurePhase multiple times, but only need this once.
-  dontFixCmake = true;
   # We setup custom build directories.
   dontUseCmakeBuildDir = true;
 
@@ -459,10 +457,6 @@ stdenv.mkDerivation {
            hash = "sha256-wPZQ4wtEWk8HaKMfzjamlU6p/IW5EFiTssY63rGM+ZA=";
          }
        }
-
-       # NOTE: This interferes with ABI stability on Darwin, which uses the system
-       # libraries in the hardcoded path /usr/lib/swift.
-       fixCmakeFiles .
      ''}
   '';
 
diff --git a/pkgs/development/libraries/irrlicht/mac.nix b/pkgs/development/libraries/irrlicht/mac.nix
index 032d788e8882..b99806505961 100644
--- a/pkgs/development/libraries/irrlicht/mac.nix
+++ b/pkgs/development/libraries/irrlicht/mac.nix
@@ -27,7 +27,6 @@ stdenv.mkDerivation {
   '';
 
   patches = [ ./mac_device.patch ];
-  dontFixCmake = true;
 
   cmakeFlags = [
     "-DIRRLICHT_STATIC_LIBRARY=ON"
diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 75228d1e36eb..ccdc6526e21e 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -153,7 +153,6 @@ let
     propagatedBuildInputs = deps ++ extraPropagatedBuildInputs;
     strictDeps = true;
 
-    dontFixCmake = true;
     cmakeFlags = [ "-DQT_MAJOR_VERSION=6" ] ++ extraCmakeFlags;
 
     separateDebugInfo = true;
