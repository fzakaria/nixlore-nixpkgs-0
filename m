From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] SDL_compat: rename to the real name, no capitals, no underscores
Date: Tue, 19 May 2026 17:07:58 +0000
Message-ID: <522006.patch.623c4ea4fd45@nixpkgs.nixlore.dev>
In-Reply-To: <522006@nixpkgs.nixlore.dev>
References: <522006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522006/commits/623c4ea4fd45e1cd941b4d161047569378bc5ef7
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. SDL_compat is not the library's name, it is sdl12-compat
2. Underscores are not allows in nixpkgs package names
3. Capitals are not allowed in nixpkgs package names
---
 pkgs/by-name/sd/SDL_compat/find-headers.patch |  26 ----
 pkgs/by-name/sd/SDL_compat/package.nix        | 120 -----------------
 pkgs/by-name/sd/SDL_compat/setup-hook.sh      |  16 ---
 .../sd/sdl12-compat/find-headers.patch        |  26 ++++
 pkgs/by-name/sd/sdl12-compat/package.nix      | 123 ++++++++++++++++++
 pkgs/by-name/sd/sdl12-compat/setup-hook.sh    |  16 +++
 pkgs/top-level/all-packages.nix               |   2 +-
 7 files changed, 166 insertions(+), 163 deletions(-)
 delete mode 100644 pkgs/by-name/sd/SDL_compat/find-headers.patch
 delete mode 100644 pkgs/by-name/sd/SDL_compat/package.nix
 delete mode 100644 pkgs/by-name/sd/SDL_compat/setup-hook.sh
 create mode 100644 pkgs/by-name/sd/sdl12-compat/find-headers.patch
 create mode 100644 pkgs/by-name/sd/sdl12-compat/package.nix
 create mode 100644 pkgs/by-name/sd/sdl12-compat/setup-hook.sh

diff --git a/pkgs/by-name/sd/SDL_compat/find-headers.patch b/pkgs/by-name/sd/SDL_compat/find-headers.patch
deleted file mode 100644
index 92b48fb1c2ab..000000000000
--- a/pkgs/by-name/sd/SDL_compat/find-headers.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/sdl-config.in b/sdl-config.in
-index ce332b3..359d574 100755
---- a/sdl-config.in
-+++ b/sdl-config.in
-@@ -50,14 +50,18 @@ while test $# -gt 0; do
-       echo @PROJECT_VERSION@
-       ;;
-     --cflags)
--      echo -I${includedir}/SDL @SDL_CFLAGS@
-+      SDL_CFLAGS=""
-+      for i in @includedir@/SDL $SDL_PATH; do
-+        SDL_CFLAGS="$SDL_CFLAGS -I$i"
-+      done
-+      echo $SDL_CFLAGS @SDL_CFLAGS@
-       ;;
- @ENABLE_SHARED_TRUE@    --libs)
--@ENABLE_SHARED_TRUE@      echo -L${libdir} @SDL_RLD_FLAGS@ @SDL_LIBS@
-+@ENABLE_SHARED_TRUE@      echo -L${libdir} @SDL_RLD_FLAGS@ @SDL_LIBS@ $SDL_LIB_PATH
- @ENABLE_SHARED_TRUE@      ;;
- @ENABLE_STATIC_TRUE@@ENABLE_SHARED_TRUE@    --static-libs)
- @ENABLE_STATIC_TRUE@@ENABLE_SHARED_FALSE@    --libs|--static-libs)
--@ENABLE_STATIC_TRUE@      echo -L${libdir} @SDL_LIBS@ @SDL_STATIC_LIBS@
-+@ENABLE_STATIC_TRUE@      echo -L${libdir} @SDL_LIBS@ @SDL_STATIC_LIBS@ $SDL_LIB_PATH
- @ENABLE_STATIC_TRUE@      ;;
-     *)
-       echo "${usage}" 1>&2
diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
deleted file mode 100644
index 5252282ea6b5..000000000000
--- a/pkgs/by-name/sd/SDL_compat/package.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  lib,
-  sdl2-compat,
-  cmake,
-  darwin,
-  fetchFromGitHub,
-  libGLU,
-  libiconv,
-  libx11,
-  mesa,
-  pkg-config,
-  pkg-config-unwrapped,
-  stdenv,
-  testers,
-  dosbox,
-  SDL_image,
-  SDL_ttf,
-  SDL_mixer,
-  SDL_sound,
-  # Boolean flags
-  libGLSupported ? lib.elem stdenv.hostPlatform.system mesa.meta.platforms,
-  openglSupport ? libGLSupported,
-}:
-
-let
-  inherit (darwin) autoSignDarwinBinariesHook;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "SDL_compat";
-  version = "1.2.76";
-
-  src = fetchFromGitHub {
-    owner = "libsdl-org";
-    repo = "sdl12-compat";
-    rev = "release-" + finalAttrs.version;
-    hash = "sha256-hSHtYFn4gr8Y9cNyLBT6frDgidNCRENPtTrtGfgH3po=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    autoSignDarwinBinariesHook
-  ];
-
-  # re-export PKG_CHECK_MODULES m4 macro used by sdl.m4
-  propagatedNativeBuildInputs = [ pkg-config-unwrapped ];
-
-  buildInputs = [
-    libx11
-    sdl2-compat
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ]
-  ++ lib.optionals openglSupport [ libGLU ];
-
-  dontPatchELF = true; # don't strip rpath
-
-  cmakeFlags =
-    let
-      rpath = lib.makeLibraryPath [ sdl2-compat ];
-    in
-    [
-      (lib.cmakeFeature "CMAKE_INSTALL_RPATH" rpath)
-      (lib.cmakeFeature "CMAKE_BUILD_RPATH" rpath)
-      (lib.cmakeBool "SDL12TESTS" finalAttrs.finalPackage.doCheck)
-    ];
-
-  enableParallelBuilding = true;
-
-  # Darwin fails with "Critical error: required built-in appearance SystemAppearance not found"
-  doCheck = !stdenv.hostPlatform.isDarwin;
-  checkPhase = ''
-    runHook preCheck
-    ./test/testver
-    runHook postCheck
-  '';
-
-  postInstall = ''
-    # allow as a drop in replacement for SDL
-    # Can be removed after treewide switch from pkg-config to pkgconf
-    ln -s $out/lib/pkgconfig/sdl12_compat.pc $out/lib/pkgconfig/sdl.pc
-  '';
-
-  patches = [
-    # The setup hook scans paths of buildInputs to find SDL related packages and
-    # adds their include and library paths to environment variables. The sdl-config
-    # is patched to use these variables to produce correct flags for compiler.
-    ./find-headers.patch
-  ];
-  setupHook = ./setup-hook.sh;
-
-  passthru.tests = {
-    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-    inherit
-      SDL_image
-      SDL_ttf
-      SDL_mixer
-      SDL_sound
-      dosbox
-      ;
-  };
-
-  meta = {
-    homepage = "https://www.libsdl.org/";
-    description = "Cross-platform multimedia library - build SDL 1.2 applications against 2.0";
-    license = lib.licenses.zlib;
-    mainProgram = "sdl-config";
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    teams = [ lib.teams.sdl ];
-    platforms = lib.platforms.all;
-    pkgConfigModules = [
-      "sdl"
-      "sdl12_compat"
-    ];
-  };
-})
diff --git a/pkgs/by-name/sd/SDL_compat/setup-hook.sh b/pkgs/by-name/sd/SDL_compat/setup-hook.sh
deleted file mode 100644
index 54a9b3e8bfab..000000000000
--- a/pkgs/by-name/sd/SDL_compat/setup-hook.sh
+++ /dev/null
@@ -1,16 +0,0 @@
-addSDLPath () {
-  if [ -e "$1/include/SDL" ]; then
-    export SDL_PATH="${SDL_PATH-}${SDL_PATH:+ }$1/include/SDL"
-    # NB this doesn’t work with split dev packages because different packages
-    # will contain "include/SDL/" and "lib/" directories.
-    #
-    # However the SDL_LIB_PATH is consumed by SDL itself and serves to locate
-    # libraries like SDL_mixer, SDL_image, etc which are not split-package
-    # so the check above will only trigger on them.
-    if [ -e "$1/lib" ]; then
-      export SDL_LIB_PATH="${SDL_LIB_PATH-}${SDL_LIB_PATH:+ }-L$1/lib"
-    fi
-  fi
-}
-
-addEnvHooks "$hostOffset" addSDLPath
diff --git a/pkgs/by-name/sd/sdl12-compat/find-headers.patch b/pkgs/by-name/sd/sdl12-compat/find-headers.patch
new file mode 100644
index 000000000000..92b48fb1c2ab
--- /dev/null
+++ b/pkgs/by-name/sd/sdl12-compat/find-headers.patch
@@ -0,0 +1,26 @@
+diff --git a/sdl-config.in b/sdl-config.in
+index ce332b3..359d574 100755
+--- a/sdl-config.in
++++ b/sdl-config.in
+@@ -50,14 +50,18 @@ while test $# -gt 0; do
+       echo @PROJECT_VERSION@
+       ;;
+     --cflags)
+-      echo -I${includedir}/SDL @SDL_CFLAGS@
++      SDL_CFLAGS=""
++      for i in @includedir@/SDL $SDL_PATH; do
++        SDL_CFLAGS="$SDL_CFLAGS -I$i"
++      done
++      echo $SDL_CFLAGS @SDL_CFLAGS@
+       ;;
+ @ENABLE_SHARED_TRUE@    --libs)
+-@ENABLE_SHARED_TRUE@      echo -L${libdir} @SDL_RLD_FLAGS@ @SDL_LIBS@
++@ENABLE_SHARED_TRUE@      echo -L${libdir} @SDL_RLD_FLAGS@ @SDL_LIBS@ $SDL_LIB_PATH
+ @ENABLE_SHARED_TRUE@      ;;
+ @ENABLE_STATIC_TRUE@@ENABLE_SHARED_TRUE@    --static-libs)
+ @ENABLE_STATIC_TRUE@@ENABLE_SHARED_FALSE@    --libs|--static-libs)
+-@ENABLE_STATIC_TRUE@      echo -L${libdir} @SDL_LIBS@ @SDL_STATIC_LIBS@
++@ENABLE_STATIC_TRUE@      echo -L${libdir} @SDL_LIBS@ @SDL_STATIC_LIBS@ $SDL_LIB_PATH
+ @ENABLE_STATIC_TRUE@      ;;
+     *)
+       echo "${usage}" 1>&2
diff --git a/pkgs/by-name/sd/sdl12-compat/package.nix b/pkgs/by-name/sd/sdl12-compat/package.nix
new file mode 100644
index 000000000000..d6916bee7b86
--- /dev/null
+++ b/pkgs/by-name/sd/sdl12-compat/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  sdl2-compat,
+  cmake,
+  darwin,
+  fetchFromGitHub,
+  libGLU,
+  libiconv,
+  libx11,
+  mesa,
+  pkg-config,
+  pkg-config-unwrapped,
+  stdenv,
+  testers,
+  dosbox,
+  SDL_image,
+  SDL_ttf,
+  SDL_mixer,
+  SDL_sound,
+  # Boolean flags
+  libGLSupported ? lib.elem stdenv.hostPlatform.system mesa.meta.platforms,
+  openglSupport ? libGLSupported,
+}:
+
+let
+  inherit (darwin) autoSignDarwinBinariesHook;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sdl12-compat";
+  version = "1.2.76";
+
+  src = fetchFromGitHub {
+    owner = "libsdl-org";
+    repo = "sdl12-compat";
+    rev = "release-" + finalAttrs.version;
+    hash = "sha256-hSHtYFn4gr8Y9cNyLBT6frDgidNCRENPtTrtGfgH3po=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    autoSignDarwinBinariesHook
+  ];
+
+  # re-export PKG_CHECK_MODULES m4 macro used by sdl.m4
+  propagatedNativeBuildInputs = [ pkg-config-unwrapped ];
+
+  buildInputs = [
+    libx11
+    sdl2-compat
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ]
+  ++ lib.optionals openglSupport [ libGLU ];
+
+  dontPatchELF = true; # don't strip rpath
+
+  cmakeFlags =
+    let
+      rpath = lib.makeLibraryPath [ sdl2-compat ];
+    in
+    [
+      (lib.cmakeFeature "CMAKE_INSTALL_RPATH" rpath)
+      (lib.cmakeFeature "CMAKE_BUILD_RPATH" rpath)
+      (lib.cmakeBool "SDL12TESTS" finalAttrs.finalPackage.doCheck)
+    ];
+
+  enableParallelBuilding = true;
+
+  # Darwin fails with "Critical error: required built-in appearance SystemAppearance not found"
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  checkPhase = ''
+    runHook preCheck
+    ./test/testver
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    # allow as a drop in replacement for SDL
+    # Can be removed after treewide switch from pkg-config to pkgconf
+    ln -s $out/lib/pkgconfig/sdl12_compat.pc $out/lib/pkgconfig/sdl.pc
+  '';
+
+  patches = [
+    # The setup hook scans paths of buildInputs to find SDL related packages and
+    # adds their include and library paths to environment variables. The sdl-config
+    # is patched to use these variables to produce correct flags for compiler.
+    ./find-headers.patch
+  ];
+  setupHook = ./setup-hook.sh;
+
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+    inherit
+      SDL_image
+      SDL_ttf
+      SDL_mixer
+      SDL_sound
+      dosbox
+      ;
+  };
+
+  meta = {
+    homepage = "https://www.libsdl.org/";
+    description = "Cross-platform multimedia library - build SDL 1.2 applications against 2.0";
+    license = lib.licenses.zlib;
+    mainProgram = "sdl-config";
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    teams = [ lib.teams.sdl ];
+    platforms = lib.platforms.all;
+    pkgConfigModules = [
+      "sdl"
+      "sdl12_compat"
+    ];
+  };
+})
diff --git a/pkgs/by-name/sd/sdl12-compat/setup-hook.sh b/pkgs/by-name/sd/sdl12-compat/setup-hook.sh
new file mode 100644
index 000000000000..54a9b3e8bfab
--- /dev/null
+++ b/pkgs/by-name/sd/sdl12-compat/setup-hook.sh
@@ -0,0 +1,16 @@
+addSDLPath () {
+  if [ -e "$1/include/SDL" ]; then
+    export SDL_PATH="${SDL_PATH-}${SDL_PATH:+ }$1/include/SDL"
+    # NB this doesn’t work with split dev packages because different packages
+    # will contain "include/SDL/" and "lib/" directories.
+    #
+    # However the SDL_LIB_PATH is consumed by SDL itself and serves to locate
+    # libraries like SDL_mixer, SDL_image, etc which are not split-package
+    # so the check above will only trigger on them.
+    if [ -e "$1/lib" ]; then
+      export SDL_LIB_PATH="${SDL_LIB_PATH-}${SDL_LIB_PATH:+ }-L$1/lib"
+    fi
+  fi
+}
+
+addEnvHooks "$hostOffset" addSDLPath
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6aebc6eae849..833fd96e65c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7247,7 +7247,7 @@ with pkgs;
     };
   };
 
-  SDL = SDL_compat;
+  SDL = sdl12-compat;
   SDL2 = sdl2-compat;
 
   sev-snp-measure = with python3Packages; toPythonApplication sev-snp-measure;
