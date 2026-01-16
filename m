From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stuntrally: 2.7 -> 3.3
Date: Fri, 16 Jan 2026 02:31:57 +0000
Message-ID: <480568.patch.e67ebfeebdd6@nixpkgs.nixlore.dev>
In-Reply-To: <480568@nixpkgs.nixlore.dev>
References: <480568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480568/commits/e67ebfeebdd65654e84e055f6858da3f2ae67287
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mygui-next/package.nix        |  82 +++++++++++
 .../libraries/ogre-next/default.nix           | 135 ++++++++++++++++++
 pkgs/games/stuntrally/default.nix             | 112 +++++++++++----
 pkgs/top-level/all-packages.nix               |   4 +
 4 files changed, 309 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/my/mygui-next/package.nix
 create mode 100644 pkgs/development/libraries/ogre-next/default.nix

diff --git a/pkgs/by-name/my/mygui-next/package.nix b/pkgs/by-name/my/mygui-next/package.nix
new file mode 100644
index 000000000000..a35533f83aeb
--- /dev/null
+++ b/pkgs/by-name/my/mygui-next/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  boost,
+  freetype,
+  libuuid,
+  ois,
+  withOgre ? false,
+  ogre,
+  libGL,
+  libGLU,
+  libX11,
+}:
+
+let
+  renderSystem = if withOgre then "8" else "4";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mygui";
+  version = "3.4.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "cryham";
+    repo = "mygui-next";
+    # https://github.com/cryham/mygui-next/tree/ogre3
+    rev = "ogre3";
+    sha256 = "0yy294l7s5yfn3nk44zdi8rq9j3xkf4paal6iimqp4g6qr72pka7";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    freetype
+    libuuid
+    ois
+  ]
+  ++ lib.optionals withOgre [
+    ogre
+  ]
+  ++ lib.optionals (!withOgre && stdenv.hostPlatform.isLinux) [
+    libGL
+    libGLU
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libX11
+    libX11
+  ];
+
+  # Tools are disabled due to compilation failures.
+  cmakeFlags = [
+    (lib.cmakeBool "MYGUI_BUILD_DEMOS" false)
+    (lib.cmakeBool "MYGUI_BUILD_TOOLS" false)
+    (lib.cmakeBool "MYGUI_DONT_USE_OBSOLETE" true)
+    (lib.cmakeFeature "MYGUI_RENDERSYSTEM" renderSystem)
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString withOgre "-I${ogre}/include/OGRE -I${ogre}/include/OGRE/Hlms/Common -I${ogre}/include/OGRE/Hlms/Unlit -I${ogre}/include/OGRE/Hlms/Pbs";
+
+  meta = {
+    homepage = "http://mygui.info/";
+    changelog = "https://github.com/MyGUI/mygui/releases/tag/MyGUI${finalAttrs.version}";
+    description = "Library for creating GUIs for games and 3D applications";
+    maintainers = with lib.maintainers; [ sigmasquadron ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+
+    # error: implicit instantiation of undefined template 'std::char_traits'
+    badPlatforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/development/libraries/ogre-next/default.nix b/pkgs/development/libraries/ogre-next/default.nix
new file mode 100644
index 000000000000..9809a65d4e63
--- /dev/null
+++ b/pkgs/development/libraries/ogre-next/default.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  unzip,
+  SDL2,
+  boost,
+  freetype,
+  libpng,
+  ois,
+  pugixml,
+  zziplib,
+  rapidjson,
+  xcbutil,
+  # linux
+  libglut,
+  libGL,
+  libGLU,
+  libICE,
+  libSM,
+  libX11,
+  libXaw,
+  libXmu,
+  libXrandr,
+  libXrender,
+  libXt,
+  libXxf86vm,
+  xorgproto,
+  # optional
+  withNvidiaCg ? false,
+  nvidia_cg_toolkit,
+  withSamples ? false,
+}:
+
+let
+  common =
+    {
+      version,
+      hash,
+      imguiVersion,
+      imguiHash,
+    }:
+    let
+      imgui.src = fetchFromGitHub {
+        owner = "ocornut";
+        repo = "imgui";
+        rev = "v${imguiVersion}";
+        hash = imguiHash;
+      };
+    in
+    stdenv.mkDerivation {
+      pname = "ogre";
+      inherit version;
+
+      src = fetchFromGitHub {
+        owner = "OGRECave";
+        repo = "ogre-next";
+        rev = "v${version}";
+        inherit hash;
+      };
+
+      postPatch = ''
+        mkdir -p build
+        cp -R ${imgui.src} build/imgui-${imguiVersion}
+        chmod -R u+w build/imgui-${imguiVersion}
+      '';
+
+      nativeBuildInputs = [
+        cmake
+        pkg-config
+        unzip
+      ];
+
+      buildInputs = [
+        SDL2
+        boost
+        freetype
+        libpng
+        ois
+        pugixml
+        zziplib
+        rapidjson
+        xcbutil
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        libglut
+        libGL
+        libGLU
+        libICE
+        libSM
+        libX11
+        libXaw
+        libXmu
+        libXrandr
+        libXrender
+        libXt
+        libXxf86vm
+        xorgproto
+      ]
+      ++ lib.optionals withNvidiaCg [
+        nvidia_cg_toolkit
+      ];
+
+      cmakeFlags = [
+        (lib.cmakeBool "OGRE_BUILD_DEPENDENCIES" false)
+        (lib.cmakeBool "OGRE_BUILD_SAMPLES" withSamples)
+        "-DOGRE_CONFIG_ENABLE_STBI=ON"
+        "-DOGRE_CONFIG_ENABLE_FREEIMAGE=OFF"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        (lib.cmakeBool "OGRE_BUILD_LIBS_AS_FRAMEWORKS" false)
+      ];
+
+      meta = {
+        description = "3D Object-Oriented Graphics Rendering Engine";
+        homepage = "https://www.ogre3d.org/";
+        maintainers = with lib.maintainers; [
+          raskin
+          wegank
+        ];
+        platforms = lib.platforms.unix;
+        license = lib.licenses.mit;
+      };
+    };
+in
+{
+  ogre-next_3 = common {
+    version = "3.0.0";
+    hash = "sha256-nJkCGKl9+6gApVtqk5OZjTOJllAJIiBKuquTYvR4NPs=";
+    imguiVersion = "1.91.9b";
+    imguiHash = "sha256-dkukDP0HD8CHC2ds0kmqy7KiGIh4148hMCyA1QF3IMo=";
+  };
+}
diff --git a/pkgs/games/stuntrally/default.nix b/pkgs/games/stuntrally/default.nix
index 656d4ca91510..71419b399d78 100644
--- a/pkgs/games/stuntrally/default.nix
+++ b/pkgs/games/stuntrally/default.nix
@@ -4,8 +4,8 @@
   stdenv,
   cmake,
   boost,
-  ogre_13,
-  mygui,
+  ogre-next_3,
+  mygui-next,
   ois,
   SDL2,
   libX11,
@@ -18,48 +18,110 @@
   openal,
   tinyxml,
   tinyxml-2,
+  rapidjson,
 }:
 
 let
-  stuntrally_ogre = ogre_13.overrideAttrs (old: {
+  stuntrally_ogre = ogre-next_3.overrideAttrs (old: {
     cmakeFlags = old.cmakeFlags ++ [
       "-DOGRE_NODELESS_POSITIONING=ON"
       "-DOGRE_RESOURCEMANAGER_STRICT=0"
+      "-DOGRE_BUILD_COMPONENT_PLANAR_REFLECTIONS=1"
+      "-DOGRE_CONFIG_THREAD_PROVIDER=0"
+      "-DOGRE_CONFIG_THREADS=0"
     ];
   });
-  stuntrally_mygui = mygui.override {
-    withOgre = true;
-    ogre = stuntrally_ogre;
-  };
+  stuntrally_mygui = (
+    mygui-next.override {
+      withOgre = true;
+      ogre = stuntrally_ogre;
+    }
+  );
 in
 
 stdenv.mkDerivation rec {
   pname = "stuntrally";
-  version = "2.7";
+  version = "3.3";
 
   src = fetchFromGitHub {
     owner = "stuntrally";
-    repo = "stuntrally";
+    repo = "stuntrally3";
     rev = version;
-    hash = "sha256-0Eh9ilIHSh/Uz8TuPnXxLQfy7KF7qqNXUgBXQUCz9ys=";
+    hash = "sha256-BJMMsJ/ONZTpvXetaaHlgm6rih9oZmtJNBXv0IM855Y=";
   };
   tracks = fetchFromGitHub {
     owner = "stuntrally";
-    repo = "tracks";
+    repo = "tracks3";
     rev = version;
-    hash = "sha256-fglm1FetFGHM/qGTtpxDb8+k2iAREn5DQR5GPujuLms=";
+    hash = "sha256-nvIN5hIfTfnuJdlLNlmpmYo3WQhUxYWz14OFra/55w4=";
   };
 
-  postPatch = ''
-    substituteInPlace config/*-default.cfg \
-      --replace "screenshot_png = off" "screenshot_png = on"
-    substituteInPlace source/*/BaseApp_Create.cpp \
-      --replace "Codec_FreeImage" "Codec_STBI"
-  '';
-
   preConfigure = ''
-    rmdir data/tracks
     ln -s ${tracks}/ data/tracks
+
+    # Create FindOGRE.cmake to locate Ogre3 via pkg-config
+    cat > CMake/FindOGRE.cmake <<EOF
+    find_package(PkgConfig REQUIRED)
+    pkg_check_modules(OGRE_PC REQUIRED OGRE)
+
+    find_path(OGRE_INCLUDE_DIRS NAMES Ogre.h HINTS \''${OGRE_PC_INCLUDE_DIRS})
+    find_library(OGRE_LIBRARY NAMES OgreMain HINTS \''${OGRE_PC_LIBRARY_DIRS})
+    find_library(OGRE_HLMS_PBS_LIB NAMES OgreHlmsPbs HINTS \''${OGRE_PC_LIBRARY_DIRS})
+    find_library(OGRE_HLMS_UNLIT_LIB NAMES OgreHlmsUnlit HINTS \''${OGRE_PC_LIBRARY_DIRS})
+    find_library(OGRE_OVERLAY_LIB NAMES OgreOverlay HINTS \''${OGRE_PC_LIBRARY_DIRS})
+
+    set(OGRE_LIBRARIES \''${OGRE_LIBRARY} \''${OGRE_HLMS_PBS_LIB} \''${OGRE_HLMS_UNLIT_LIB} \''${OGRE_OVERLAY_LIB})
+
+    include(FindPackageHandleStandardArgs)
+    find_package_handle_standard_args(OGRE DEFAULT_MSG OGRE_LIBRARIES OGRE_INCLUDE_DIRS)
+
+    if(OGRE_FOUND)
+        if(NOT TARGET OGRE::OGRE)
+            add_library(OGRE::OGRE UNKNOWN IMPORTED)
+            set_target_properties(OGRE::OGRE PROPERTIES
+                IMPORTED_LOCATION "\''${OGRE_LIBRARY}"
+                INTERFACE_LINK_LIBRARIES "\''${OGRE_HLMS_PBS_LIB};\''${OGRE_HLMS_UNLIT_LIB};\''${OGRE_OVERLAY_LIB}"
+                INTERFACE_INCLUDE_DIRECTORIES "\''${OGRE_INCLUDE_DIRS}"
+                INTERFACE_COMPILE_OPTIONS "\''${OGRE_PC_CFLAGS_OTHER}"
+            )
+        endif()
+    endif()
+    EOF
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-I${stuntrally_ogre}/include/OGRE/Hlms/Common -I${stuntrally_ogre}/include/OGRE/Hlms/Unlit -I${stuntrally_ogre}/include/OGRE/Hlms/Pbs -I${stuntrally_ogre}/include/OGRE/Overlay";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share/stuntrally3
+
+    # Copy binaries
+    install -m755 ../bin/Release/stuntrally3 $out/bin/
+    install -m755 ../bin/Release/sr-editor3 $out/bin/
+
+    # Copy data and config
+    cp -r ../data $out/share/stuntrally3/
+    cp -r ../config $out/share/stuntrally3/
+
+    # Symlink to root for relative path lookup
+    ln -s $out/share/stuntrally3/data $out/data
+    ln -s $out/share/stuntrally3/config $out/config
+
+    # Generate plugins.cfg
+    echo "PluginFolder=${stuntrally_ogre}/lib/OGRE" > $out/share/stuntrally3/plugins.cfg
+    echo "Plugin=RenderSystem_GL3Plus" >> $out/share/stuntrally3/plugins.cfg
+    echo "Plugin=Plugin_ParticleFX" >> $out/share/stuntrally3/plugins.cfg
+
+    # Wrap binaries to find data and force X11
+    for bin in stuntrally3 sr-editor3; do
+      wrapProgram $out/bin/$bin \
+        --chdir "$out/share/stuntrally3" \
+        --set SDL_VIDEODRIVER x11
+    done
+
+    runHook postInstall
   '';
 
   nativeBuildInputs = [
@@ -81,13 +143,15 @@ stdenv.mkDerivation rec {
     openal
     tinyxml
     tinyxml-2
+    rapidjson
   ];
 
-  meta = {
+  meta = with lib; {
     description = "Stunt Rally game with Track Editor, based on VDrift and OGRE";
     homepage = "http://stuntrally.tuxfamily.org/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ pSub ];
-    platforms = lib.platforms.linux;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pSub ];
+    platforms = platforms.linux;
+    mainProgram = "stuntrally3";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d744ba764a4..75a6dd3ae9ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7703,6 +7703,10 @@ with pkgs;
     ogre_14
     ;
 
+  inherit (callPackages ../development/libraries/ogre-next { })
+    ogre-next_3
+    ;
+
   ogre = ogre_14;
 
   openal = openalSoft;
