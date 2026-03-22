From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keeperrl: alpha34 -> 1.0-hotfix-19; refactor
Date: Sun, 22 Mar 2026 05:29:20 +0000
Message-ID: <502113.patch.242e3d1a1f65@nixpkgs.nixlore.dev>
In-Reply-To: <502113@nixpkgs.nixlore.dev>
References: <502113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502113/commits/242e3d1a1f65fa02f8ee3a064c537fc2143085ac
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../ke/keeperrl/fix-no-steamworks.patch       | 136 ++++++++++
 pkgs/by-name/ke/keeperrl/package.nix          | 245 ++++++++++++------
 2 files changed, 301 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/ke/keeperrl/fix-no-steamworks.patch

diff --git a/pkgs/by-name/ke/keeperrl/fix-no-steamworks.patch b/pkgs/by-name/ke/keeperrl/fix-no-steamworks.patch
new file mode 100644
index 000000000000..32235e04ee5f
--- /dev/null
+++ b/pkgs/by-name/ke/keeperrl/fix-no-steamworks.patch
@@ -0,0 +1,136 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 125a07b4..335ac536 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,8 +1,9 @@
+ cmake_minimum_required (VERSION 2.6)
+ project(keeper)
++option(ENABLE_STEAM "Enable Steam integration" ON)
+ set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
+ # set default cxxflags
+-set (CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -std=c++1y -Wno-sign-compare -Wno-unused-variable -Wno-shift-count-overflow -ftemplate-depth=512 -DUSE_STEAMWORKS -I /home/michal/keeperrl/extern/steamworks/public")
++set (CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -std=c++1y -Wno-sign-compare -Wno-unused-variable -Wno-shift-count-overflow -ftemplate-depth=512")
+ # clang specific cflags
+ if(${CMAKE_CXX_COMPILER_ID} MATCHES "Clang")
+     set (CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wno-tautological-constant-out-of-range-compare -Wno-mismatched-tags")
+@@ -14,8 +15,13 @@ set(STDAFX_H_GCH "${CMAKE_CURRENT_BINARY_DIR}/stdagx.h.gch")
+ # set debug cxxflags
+ set (CMAKE_CXX_FLAGS_DEBUG "${CMAKE_CXX_FLAGS_DEBUG} -Wimplicit-fallthrough -Wno-unused-function")
+ #if ((${CMAKE_BUILD_TYPE} MATCHES "Debug") AND (${CMAKE_CXX_COMPILER_ID} MATCHES "Clang"))
+-set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -fuse-ld=lld -L ${CMAKE_CURRENT_SOURCE_DIR}/extern/steamworks/redistributable_bin/linux64/ -L /usr/local/lib -lsteam_api -Wl,-rpath=. -Wl,--gdb-index")
++set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -fuse-ld=lld -L /usr/local/lib -Wl,-rpath=. -Wl,--gdb-index")
+   #endif()
++if(ENABLE_STEAM)
++    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -DUSE_STEAMWORKS -I ${CMAKE_CURRENT_SOURCE_DIR}/extern/steamworks/public")
++    set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -L ${CMAKE_CURRENT_SOURCE_DIR}/extern/steamworks/redistributable_bin/linux64/ -lsteam_api")
++endif()
++
+ 
+ # additional cmake modules directory
+ set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} "${CMAKE_SOURCE_DIR}/cmake/")
+@@ -67,6 +73,9 @@ add_custom_command(
+ 
+ # rules to create `keeper` binary
+ file(GLOB SOURCES "*.cpp" "extern/*.cpp")
++if(NOT ENABLE_STEAM)
++    list(FILTER SOURCES EXCLUDE REGEX ".*steam_.*\\.cpp$")
++endif()
+ add_executable(keeper ${SOURCES} ${KEEPER_VERSION_H} ${CHECK_SERIAL_STAMP})
+ target_include_directories(keeper PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
+ target_include_directories(keeper PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/extern)
+diff --git a/fx_particle_system.cpp b/fx_particle_system.cpp
+index bcd5d1f5..6efb6d80 100644
+--- a/fx_particle_system.cpp
++++ b/fx_particle_system.cpp
+@@ -162,7 +162,9 @@ void defaultEmitParticle(AnimationContext &ctx, EmissionState &em, Particle &new
+ }
+ 
+ array<FVec2, 4> DrawContext::quadCorners(FVec2 pos, FVec2 size, float rotation) const {
++#ifndef NDEBUG
+   PASSERT(size.x >= 0 && size.y >= 0) << size.x << " " << size.y;
++#endif
+   auto corners = FRect(pos - size * 0.5f, pos + size * 0.5f).corners();
+   if (rotation != 0.0f) {
+     auto sc = sincos(rotation);
+diff --git a/main.cpp b/main.cpp
+index acafb532..02e5e41c 100644
+--- a/main.cpp
++++ b/main.cpp
+@@ -331,8 +331,8 @@ static int keeperMain(po::parser& commandLineFlags) {
+   #else
+     AppConfig appConfig(dataPath.file("appconfig-dev.txt"));
+   #endif
++  steamInput = make_unique<MySteamInput>();
+   #ifdef USE_STEAMWORKS
+-    steamInput = make_unique<MySteamInput>();
+     optional<steam::Client> steamClient;
+     if (appConfig.get<int>("steamworks") > 0) {
+       if (steam::initAPI()) {
+diff --git a/steamless_achievements.cpp b/steamless_achievements.cpp
+new file mode 100644
+index 00000000..c0b14053
+--- /dev/null
++++ b/steamless_achievements.cpp
+@@ -0,0 +1,11 @@
++#ifndef USE_STEAMWORKS
++#include "steam_achievements.h"
++#include "achievement_id.h"
++
++SteamAchievements::SteamAchievements() {
++}
++
++void SteamAchievements::achieve(AchievementId id) {
++}
++
++#endif // USE_STEAMWORKS
+diff --git a/steamless_input.cpp b/steamless_input.cpp
+new file mode 100644
+index 00000000..f5d94e17
+--- /dev/null
++++ b/steamless_input.cpp
+@@ -0,0 +1,45 @@
++#ifndef USE_STEAMWORKS
++#include "steam_input.h"
++
++void MySteamInput::init() {
++}
++
++void MySteamInput::detectControllers() {
++}
++
++bool MySteamInput::isPressed(ControllerKey key) {
++  return false;
++}
++
++optional<FilePath> MySteamInput::getGlyph(ControllerKey key) {
++  return none;
++}
++
++void MySteamInput::runFrame() {
++}
++
++pair<double, double> MySteamInput::getJoyPos(ControllerJoy j) {
++  return {0, 0};
++}
++
++void MySteamInput::setGameActionLayer(GameActionLayer layer) {
++}
++
++optional<ControllerKey> MySteamInput::getEvent() {
++  return none;
++}
++
++void MySteamInput::showBindingScreen() {
++}
++
++bool MySteamInput::isRunningOnDeck() {
++  return false;
++}
++
++void MySteamInput::showFloatingKeyboard(Rectangle field) {
++}
++
++void MySteamInput::dismissFloatingKeyboard() {
++}
++
++#endif // USE_STEAMWORKS
diff --git a/pkgs/by-name/ke/keeperrl/package.nix b/pkgs/by-name/ke/keeperrl/package.nix
index 91f08b1e74d3..7386820dcde8 100644
--- a/pkgs/by-name/ke/keeperrl/package.nix
+++ b/pkgs/by-name/ke/keeperrl/package.nix
@@ -2,7 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  symlinkJoin,
   requireFile,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  libicns,
+  cmake,
   openal,
   curl,
   libogg,
@@ -10,96 +16,175 @@
   SDL2,
   SDL2_image,
   zlib,
-  clang,
   libtheora,
+  boost,
+  libGL,
   unfree_assets ? false,
 }:
 
 let
-  pname = "keeperrl";
-  version = "alpha34";
-
-  free_src = fetchFromGitHub {
-    owner = "miki151";
-    repo = "keeperrl";
-    rev = version;
-    sha256 = "sha256-0sww+ppctXvxMouclG3OdXpcNgrrOZJw9z8s2GhJ+IE=";
+  assets = stdenv.mkDerivation {
+    pname = "keeperrl-assets";
+    version = unwrapped.version;
+
+    # TODO: use fetchItchIo
+    src = requireFile rec {
+      name = "keeperrl_data_alpha34.tar.gz";
+      message = ''
+        This nix expression requires that the KeeperRL art assets are already
+        part of the store. These can be obtained from a purchased copy of the game
+        and found in the "data" directory. Make a tar archive of this directory
+        with
+
+        "tar czf ${name} data"
+
+        Then add this archive to the nix store with
+
+        "nix-prefetch-url file://$PWD/${name}".
+      '';
+      sha256 = "0115pxdzdyma2vicxgr0j21pp82gxdyrlj090s8ihp0b50f0nlll";
+      meta.license = lib.licenses.unfree;
+    };
+
+    installPhase = ''
+      mkdir -p $out/share/keeperrl
+      cp -r . $out/share/keeperrl/data
+    '';
   };
 
-  assets = requireFile rec {
-    name = "keeperrl_data_${version}.tar.gz";
-    message = ''
-      This nix expression requires that the KeeperRL art assets are already
-      part of the store. These can be obtained from a purchased copy of the game
-      and found in the "data" directory. Make a tar archive of this directory
-      with
+  unwrapped = stdenv.mkDerivation (finalAttrs: {
+    pname = "keeperrl";
+    version = "1.0-hotfix-19";
+
+    src = fetchFromGitHub {
+      owner = "miki151";
+      repo = "keeperrl";
+      tag = lib.replaceStrings [ "." "-" ] [ "_" "_" ] finalAttrs.version;
+      postCheckout = ''
+        pushd $out
+        bash gen_version.sh # uses git to get information to generate version.h
+        mv cmake/FindOGG.cmake cmake/FindOgg.cmake # reproducibility on case-insensitive filesystems
+        popd
+      '';
+      hash = "sha256-tD8cu+fbNBkOe/9iRYXMI/6Iqd28WQdL01aWP0hXhKA=";
+    };
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    patches = [
+      # Add basic support without steam_api + NDEBUG small fix
+      # https://github.com/miki151/keeperrl/pull/2042
+      ./fix-no-steamworks.patch
+    ];
 
-      "tar czf ${name} data"
+    postPatch = ''
+      rm gen_version.sh # already ran in postCheckout
+      rm check_serial.sh # rev: command not found; does not seem to be useful anyway
+
+      substituteInPlace CMakeLists.txt --replace-fail \
+        ' -fuse-ld=lld -L /usr/local/lib -Wl,-rpath=. -Wl,--gdb-index' ""
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace mac/keeper-Info.plist \
+        --replace-fail '>''${EXECUTABLE_NAME}<' '>keeperrl<' \
+        --replace-fail '.''${PRODUCT_NAME:rfc1034identifier}<' '.keeperrl<' \
+        --replace-fail '>''${PRODUCT_NAME}<' '>KeeperRL<' \
+        --replace-fail $'<key>CFBundleIconFile</key>\n\t<string></string>' $'<key>CFBundleIconFile</key>\n\t<string>keeperrl</string>'
+    '';
+
+    buildInputs = [
+      openal
+      curl
+      libogg
+      libvorbis
+      libtheora
+      SDL2
+      SDL2_image
+      zlib
+      libGL
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin boost;
+
+    nativeBuildInputs = [
+      cmake
+      copyDesktopItems
+      makeWrapper
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin libicns;
+
+    env.NIX_CFLAGS_COMPILE = toString (
+      [
+        "-Wno-missing-template-arg-list-after-template-kw"
+        "-DDATA_DIR=\"${placeholder "out"}/share/keeperrl\""
+      ]
+      ++ lib.optional stdenv.hostPlatform.isDarwin "-DOSX=true"
+    );
+
+    enableParallelBuilding = true;
+
+    cmakeFlags = [
+      (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+      (lib.cmakeBool "ENABLE_LOCAL_USER_DIR" true)
+      (lib.cmakeBool "ENABLE_STEAM" false)
+    ];
 
-      Then add this archive to the nix store with
+    installPhase = ''
+      runHook preInstall
 
-      "nix-prefetch-url file://$PWD/${name}".
+      install -Dm755 keeper $out/bin/keeper
+
+      cd .. # exit cmake build dir
+      mkdir -p $out/share/keeperrl
+      cp -a appconfig.txt $out/share/keeperrl/appconfig.txt
+      cp -ar data_free $out/share/keeperrl
+      cp -ar data_contrib $out/share/keeperrl
+
+      mkdir -p $out/share/icons/hicolor/48x48/apps
+      ln -s $out/share/keeperrl/data_free/images/icon.png $out/share/icons/hicolor/48x48/apps/keeperrl.png
+
+      runHook postInstall
+    '';
+
+    postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications/KeeperRL.app/Contents/{MacOS,Resources}
+      ln -s $out/bin/keeper $out/Applications/KeeperRL.app/Contents/MacOS/keeper
+      cp mac/keeper-Info.plist $out/Applications/KeeperRL.app/Contents/Info.plist
+      png2icns $out/Applications/KeeperRL.app/Contents/Resources/keeperrl.icns data_free/images/icon.png
     '';
-    sha256 = "0115pxdzdyma2vicxgr0j21pp82gxdyrlj090s8ihp0b50f0nlll";
-  };
-in
 
-stdenv.mkDerivation {
-  inherit pname version;
-
-  srcs = [ free_src ] ++ lib.optional unfree_assets assets;
-
-  sourceRoot = free_src.name;
-
-  postUnpack = lib.optionalString unfree_assets ''
-    mv data $sourceRoot
-  '';
-
-  buildInputs = [
-    openal
-    curl
-    libogg
-    libvorbis
-    libtheora
-    SDL2
-    SDL2_image
-    zlib
-    clang
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-I${lib.getInclude SDL2}/include/SDL2"
-  ];
-
-  enableParallelBuilding = true;
-
-  makeFlags = [
-    "OPT=true"
-    "RELEASE=true"
-    "DATA_DIR=$(out)/share"
-    "ENABLE_LOCAL_USER_DIR=true"
-    "NO_STEAMWORKS=true"
-  ];
-
-  installPhase = ''
-    install -Dm755 keeper $out/bin/keeper
-    install -Dm755 appconfig.txt $out/share/appconfig.txt
-
-    cp -r data_free $out/share
-    cp -r data_contrib $out/share
-    ${lib.optionalString unfree_assets "cp -r data $out/share"}
-  '';
-
-  meta = {
-    description = "Dungeon management rogue-like";
-    mainProgram = "keeper";
-    homepage = "https://keeperrl.com/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ onny ];
-    # TODO: Add OS X
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
+    desktopItems = [
+      (makeDesktopItem {
+        name = "keeperrl";
+        comment = finalAttrs.meta.description;
+        desktopName = "KeeperRL";
+        exec = "keeper";
+        icon = "keeperrl";
+        categories = [ "Game" ];
+      })
     ];
-  };
-}
+
+    meta = {
+      description = "Dungeon management rogue-like";
+      mainProgram = "keeper";
+      homepage = "https://keeperrl.com/";
+      license = lib.licenses.gpl2Plus;
+      maintainers = with lib.maintainers; [ onny ];
+      platforms = lib.platforms.unix;
+    };
+  });
+
+in
+if unfree_assets then
+  symlinkJoin (finalAttrs: {
+    inherit (finalAttrs.passthru.unwrapped) pname version;
+    paths = [
+      finalAttrs.passthru.unwrapped
+      finalAttrs.passthru.assets
+    ];
+    passthru = unwrapped.passthru // {
+      inherit unwrapped assets;
+    };
+  })
+else
+  unwrapped
