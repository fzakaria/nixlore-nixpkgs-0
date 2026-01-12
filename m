From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] glew{,_1_10}: move to pkgs/by-name, rename from glew110
Date: Mon, 12 Jan 2026 16:31:47 +0000
Message-ID: <479415.patch.ff9c1e95f379@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/ff9c1e95f379d61b1f0ff599ac55ec1c6fddc0e5
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/build-support/appimage/default.nix     |   2 +-
 pkgs/by-name/bl/blackvoxel/package.nix      |   4 +-
 pkgs/by-name/gl/glew/package.nix            | 102 ++++++++++++++++++++
 pkgs/by-name/gl/glew_1_10/package.nix       |  73 ++++++++++++++
 pkgs/development/libraries/glew/1.10.nix    |  73 --------------
 pkgs/development/libraries/glew/default.nix | 102 --------------------
 pkgs/top-level/aliases.nix                  |   1 +
 pkgs/top-level/all-packages.nix             |   2 -
 8 files changed, 179 insertions(+), 180 deletions(-)
 create mode 100644 pkgs/by-name/gl/glew/package.nix
 create mode 100644 pkgs/by-name/gl/glew_1_10/package.nix
 delete mode 100644 pkgs/development/libraries/glew/1.10.nix
 delete mode 100644 pkgs/development/libraries/glew/default.nix

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 11de395dc1a0..fd95aea165d7 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -200,7 +200,7 @@ rec {
         libogg
         libvorbis
         SDL2_image
-        glew110
+        glew_1_10
         openssl
         libidn
         onetbb
diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
index 7b2b938a5c61..38faa31818c6 100644
--- a/pkgs/by-name/bl/blackvoxel/package.nix
+++ b/pkgs/by-name/bl/blackvoxel/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeDesktopItem,
   imagemagick,
-  glew110,
+  glew_1_10,
   SDL_compat,
   nix-update-script,
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ imagemagick ];
 
   buildInputs = [
-    glew110
+    glew_1_10
     SDL_compat
   ];
 
diff --git a/pkgs/by-name/gl/glew/package.nix b/pkgs/by-name/gl/glew/package.nix
new file mode 100644
index 000000000000..5efd402f1f02
--- /dev/null
+++ b/pkgs/by-name/gl/glew/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  cmake,
+  libGLU,
+  libXmu,
+  libXi,
+  libXext,
+  enableEGL ? (!stdenv.hostPlatform.isDarwin),
+  testers,
+  mesa,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "glew";
+  version = "2.2.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/glew/glew-${finalAttrs.version}.tgz";
+    sha256 = "1qak8f7g1iswgswrgkzc7idk7jmqgwrs58fhg2ai007v7j4q5z6l";
+  };
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+  ];
+
+  patches = [
+    # https://github.com/nigels-com/glew/pull/342
+    (fetchpatch {
+      url = "https://github.com/nigels-com/glew/commit/966e53fa153175864e151ec8a8e11f688c3e752d.diff";
+      hash = "sha256-xsSwdAbdWZA4KVoQhaLlkYvO711i3QlHGtv6v1Omkhw=";
+    })
+
+    # don't make EGL support disable GLX, use the same patch as ArchLinux
+    # https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/blob/ca08ff5d4cd3548a593eb1118d0a84b0c3670349/egl+glx.patch
+    (fetchpatch {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/raw/ca08ff5d4cd3548a593eb1118d0a84b0c3670349/egl+glx.patch?inline=false";
+      hash = "sha256-IG3FPhhaor1kshEH3Kr8yzIHqBhczRwCqH7ZeDwlzGE=";
+    })
+
+    # cmake 4 compatibility
+    (fetchpatch {
+      url = "https://github.com/nigels-com/glew/commit/a4d8b2a2a30576eb1b984ba5d573702acfc5b92e.diff";
+      hash = "sha256-S6Om0A4y5po2rHl8OXcue2zOcBpCmBZYvf10LfKEYfI=";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libXmu
+    libXi
+    libXext
+  ];
+  propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libGLU ]; # GL/glew.h includes GL/glu.h
+
+  cmakeDir = "cmake";
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+  ]
+  ++ lib.optional enableEGL "-DGLEW_EGL=ON";
+
+  postInstall = ''
+    moveToOutput lib/cmake "''${!outputDev}"
+    moveToOutput lib/pkgconfig "''${!outputDev}"
+
+    cat >> "''${!outputDev}"/lib/cmake/glew/glew-config.cmake <<EOF
+    # nixpkg's workaround for a cmake bug
+    # https://discourse.cmake.org/t/the-findglew-cmake-module-does-not-set-glew-libraries-in-some-cases/989/3
+    set(GLEW_VERSION "$version")
+    set(GLEW_LIBRARIES GLEW::glew\''${_glew_target_postfix})
+    get_target_property(GLEW_INCLUDE_DIRS GLEW::glew\''${_glew_target_postfix} INTERFACE_INCLUDE_DIRECTORIES)
+    set_target_properties(GLEW::GLEW\''${_glew_target_postfix} PROPERTIES
+        IMPORTED_LINK_INTERFACE_LIBRARIES_RELEASE ""
+        IMPORTED_IMPLIB_RELEASE "GLEW"
+        IMPORTED_IMPLIB_DEBUG "GLEW"
+    )
+    EOF
+  '';
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "OpenGL extension loading library for C/C++";
+    homepage = "https://glew.sourceforge.net/";
+    license = with lib.licenses; [
+      # modified bsd
+      free
+      mit
+      gpl2Only
+    ]; # For full details, see https://github.com/nigels-com/glew#copyright-and-licensing
+    pkgConfigModules = [ "glew" ];
+    platforms =
+      if enableEGL then
+        lib.subtractLists lib.platforms.darwin mesa.meta.platforms
+      else
+        mesa.meta.platforms;
+  };
+})
diff --git a/pkgs/by-name/gl/glew_1_10/package.nix b/pkgs/by-name/gl/glew_1_10/package.nix
new file mode 100644
index 000000000000..9a9489e1065c
--- /dev/null
+++ b/pkgs/by-name/gl/glew_1_10/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libGLU,
+  libXmu,
+  libXi,
+  libXext,
+  testers,
+  mesa,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "glew";
+  version = "1.10.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/glew/glew-${finalAttrs.version}.tgz";
+    sha256 = "01zki46dr5khzlyywr3cg615bcal32dazfazkf360s1znqh17i4r";
+  };
+
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libXmu
+    libXi
+    libXext
+  ];
+  propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libGLU ]; # GL/glew.h includes GL/glu.h
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  patchPhase = ''
+    sed -i 's|lib64|lib|' config/Makefile.linux
+    ${lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+      sed -i -e 's/\(INSTALL.*\)-s/\1/' Makefile
+    ''}
+  '';
+
+  buildFlags = [ "all" ];
+  installFlags = [ "install.all" ];
+
+  preInstall = ''
+    export GLEW_DEST="$out"
+  '';
+
+  postInstall = ''
+    mkdir -pv $out/share/doc/glew
+    mkdir -p $dev/lib/pkgconfig
+    cp glew*.pc $dev/lib/pkgconfig
+    cp -r README.txt LICENSE.txt doc $out/share/doc/glew
+  '';
+
+  makeFlags = [
+    "SYSTEM=${if stdenv.hostPlatform.isMinGW then "mingw" else stdenv.hostPlatform.parsed.kernel.name}"
+    "CC:=$(CC)"
+    "LD:=$(CC)"
+  ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "OpenGL extension loading library for C(++)";
+    homepage = "https://glew.sourceforge.net/";
+    license = lib.licenses.free; # different files under different licenses
+    #["BSD" "GLX" "SGI-B" "GPL2"]
+    pkgConfigModules = [ "glew" ];
+    inherit (mesa.meta) platforms;
+    # The last successful Darwin Hydra build was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/development/libraries/glew/1.10.nix b/pkgs/development/libraries/glew/1.10.nix
deleted file mode 100644
index 9a9489e1065c..000000000000
--- a/pkgs/development/libraries/glew/1.10.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libGLU,
-  libXmu,
-  libXi,
-  libXext,
-  testers,
-  mesa,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "glew";
-  version = "1.10.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/glew/glew-${finalAttrs.version}.tgz";
-    sha256 = "01zki46dr5khzlyywr3cg615bcal32dazfazkf360s1znqh17i4r";
-  };
-
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libXmu
-    libXi
-    libXext
-  ];
-  propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libGLU ]; # GL/glew.h includes GL/glu.h
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  patchPhase = ''
-    sed -i 's|lib64|lib|' config/Makefile.linux
-    ${lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-      sed -i -e 's/\(INSTALL.*\)-s/\1/' Makefile
-    ''}
-  '';
-
-  buildFlags = [ "all" ];
-  installFlags = [ "install.all" ];
-
-  preInstall = ''
-    export GLEW_DEST="$out"
-  '';
-
-  postInstall = ''
-    mkdir -pv $out/share/doc/glew
-    mkdir -p $dev/lib/pkgconfig
-    cp glew*.pc $dev/lib/pkgconfig
-    cp -r README.txt LICENSE.txt doc $out/share/doc/glew
-  '';
-
-  makeFlags = [
-    "SYSTEM=${if stdenv.hostPlatform.isMinGW then "mingw" else stdenv.hostPlatform.parsed.kernel.name}"
-    "CC:=$(CC)"
-    "LD:=$(CC)"
-  ];
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    description = "OpenGL extension loading library for C(++)";
-    homepage = "https://glew.sourceforge.net/";
-    license = lib.licenses.free; # different files under different licenses
-    #["BSD" "GLX" "SGI-B" "GPL2"]
-    pkgConfigModules = [ "glew" ];
-    inherit (mesa.meta) platforms;
-    # The last successful Darwin Hydra build was in 2023
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/development/libraries/glew/default.nix b/pkgs/development/libraries/glew/default.nix
deleted file mode 100644
index 5efd402f1f02..000000000000
--- a/pkgs/development/libraries/glew/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  cmake,
-  libGLU,
-  libXmu,
-  libXi,
-  libXext,
-  enableEGL ? (!stdenv.hostPlatform.isDarwin),
-  testers,
-  mesa,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "glew";
-  version = "2.2.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/glew/glew-${finalAttrs.version}.tgz";
-    sha256 = "1qak8f7g1iswgswrgkzc7idk7jmqgwrs58fhg2ai007v7j4q5z6l";
-  };
-
-  outputs = [
-    "bin"
-    "out"
-    "dev"
-  ];
-
-  patches = [
-    # https://github.com/nigels-com/glew/pull/342
-    (fetchpatch {
-      url = "https://github.com/nigels-com/glew/commit/966e53fa153175864e151ec8a8e11f688c3e752d.diff";
-      hash = "sha256-xsSwdAbdWZA4KVoQhaLlkYvO711i3QlHGtv6v1Omkhw=";
-    })
-
-    # don't make EGL support disable GLX, use the same patch as ArchLinux
-    # https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/blob/ca08ff5d4cd3548a593eb1118d0a84b0c3670349/egl+glx.patch
-    (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/raw/ca08ff5d4cd3548a593eb1118d0a84b0c3670349/egl+glx.patch?inline=false";
-      hash = "sha256-IG3FPhhaor1kshEH3Kr8yzIHqBhczRwCqH7ZeDwlzGE=";
-    })
-
-    # cmake 4 compatibility
-    (fetchpatch {
-      url = "https://github.com/nigels-com/glew/commit/a4d8b2a2a30576eb1b984ba5d573702acfc5b92e.diff";
-      hash = "sha256-S6Om0A4y5po2rHl8OXcue2zOcBpCmBZYvf10LfKEYfI=";
-    })
-  ];
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libXmu
-    libXi
-    libXext
-  ];
-  propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libGLU ]; # GL/glew.h includes GL/glu.h
-
-  cmakeDir = "cmake";
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-  ]
-  ++ lib.optional enableEGL "-DGLEW_EGL=ON";
-
-  postInstall = ''
-    moveToOutput lib/cmake "''${!outputDev}"
-    moveToOutput lib/pkgconfig "''${!outputDev}"
-
-    cat >> "''${!outputDev}"/lib/cmake/glew/glew-config.cmake <<EOF
-    # nixpkg's workaround for a cmake bug
-    # https://discourse.cmake.org/t/the-findglew-cmake-module-does-not-set-glew-libraries-in-some-cases/989/3
-    set(GLEW_VERSION "$version")
-    set(GLEW_LIBRARIES GLEW::glew\''${_glew_target_postfix})
-    get_target_property(GLEW_INCLUDE_DIRS GLEW::glew\''${_glew_target_postfix} INTERFACE_INCLUDE_DIRECTORIES)
-    set_target_properties(GLEW::GLEW\''${_glew_target_postfix} PROPERTIES
-        IMPORTED_LINK_INTERFACE_LIBRARIES_RELEASE ""
-        IMPORTED_IMPLIB_RELEASE "GLEW"
-        IMPORTED_IMPLIB_DEBUG "GLEW"
-    )
-    EOF
-  '';
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    description = "OpenGL extension loading library for C/C++";
-    homepage = "https://glew.sourceforge.net/";
-    license = with lib.licenses; [
-      # modified bsd
-      free
-      mit
-      gpl2Only
-    ]; # For full details, see https://github.com/nigels-com/glew#copyright-and-licensing
-    pkgConfigModules = [ "glew" ];
-    platforms =
-      if enableEGL then
-        lib.subtractLists lib.platforms.darwin mesa.meta.platforms
-      else
-        mesa.meta.platforms;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d1e450b62dc6..9e03748e64b8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -697,6 +697,7 @@ mapAliases {
   gjay = throw "'gjay' has been removed as it is unmaintained upstream"; # Added 2025-05-25
   glabels = throw "'glabels' has been removed because it is no longer maintained. Consider using 'glabels-qt', which is an active fork."; # Added 2025-09-16
   glaxnimate = kdePackages.glaxnimate; # Added 2025-09-17
+  glew110 = warnAlias "'glew110' has been renamed to 'glew_1_10'" glew_1_10; # Added 2026-01-14
   glew-egl = throw "'glew-egl' has been renamed to/replaced by 'glew'"; # Converted to throw 2025-10-27
   glfw-wayland = throw "'glfw-wayland' has been renamed to/replaced by 'glfw'"; # Converted to throw 2025-10-27
   glfw-wayland-minecraft = throw "'glfw-wayland-minecraft' has been renamed to/replaced by 'glfw3-minecraft'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86272eda55f7..eee72a7c99e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6810,8 +6810,6 @@ with pkgs;
 
   graphia = qt6Packages.callPackage ../applications/science/misc/graphia { };
 
-  glew = callPackage ../development/libraries/glew { };
-  glew110 = callPackage ../development/libraries/glew/1.10.nix { };
   glfw = glfw3;
   glfw2 = callPackage ../development/libraries/glfw/2.x.nix { };
 
