From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pokerth: update to 2.1.10 with QML client
Date: Tue, 19 May 2026 20:18:05 +0000
Message-ID: <522047.patch.5ab5a4be05d1@nixpkgs.nixlore.dev>
In-Reply-To: <522047@nixpkgs.nixlore.dev>
References: <522047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522047/commits/5ab5a4be05d1e3581d234c539eeb25b151c0a737
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update PokerTH to 2.1.10 and package its QML client. Keep the maintainer metadata and provide the Qt/QML dependencies needed by the client.

Assisted-by: Codex (gpt-6-luna)
---
 doc/release-notes/rl-2611.section.md |   2 +
 pkgs/by-name/po/pokerth/package.nix  | 205 +++++++++++++++++++--------
 2 files changed, 146 insertions(+), 61 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index d1121f9f0783..99795792db99 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -42,6 +42,8 @@
   The native library is available as `dxvk_3`. The `dxvk_1` and `dxvk_2` packages remain available for older hardware and applications.
   See the [upstream release notes](https://github.com/doitsujin/dxvk/releases/tag/v3.0) for details.
 
+- `pokerth` has been updated from 1.1.2 to 2.1.10, a major release that moves the current client to Qt 6. PokerTH servers accept only the current and previous client releases, so update clients and servers together when upgrading. See the [upstream server setup guide](https://github.com/pokerth/pokerth/blob/stable/docs/server_setup_howto.txt) for compatibility and migration details.
+
 - `stirling-pdf` has been updated from 2.14.3 to 3.1.0. The default server
   build still includes login, but it now has an unfree license because those
   features contain proprietary code. Users must allow unfree packages and
diff --git a/pkgs/by-name/po/pokerth/package.nix b/pkgs/by-name/po/pokerth/package.nix
index abe08a8e5c52..19c1e0daddfe 100644
--- a/pkgs/by-name/po/pokerth/package.nix
+++ b/pkgs/by-name/po/pokerth/package.nix
@@ -1,100 +1,183 @@
 {
   lib,
   stdenv,
-  qt5,
+  qt6,
   fetchFromGitHub,
-  fetchpatch,
-  SDL,
-  SDL_mixer,
-  boost181,
-  curl,
-  gsasl,
-  libgcrypt,
-  libircclient,
-  protobuf_21,
-  sqlite,
-  tinyxml,
+  cmake,
+  makeWrapper,
+  boost,
+  protobuf,
+  openssl,
+  libiconv,
+  abseil-cpp,
   target ? "client",
 }:
 
 let
-  boost = boost181;
-  protobuf = protobuf_21;
+  isClient = target == "client";
+  isServer = target == "server";
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pokerth-${target}";
-  version = "1.1.2";
+  version = "2.1.10";
 
   src = fetchFromGitHub {
     owner = "pokerth";
     repo = "pokerth";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-j4E3VMpaPqX7+hE3wYRZZUeRD//F+K2Gp8oPmJqX5FQ=";
+    hash = "sha256-IO/exgnKYGx+cut0gGZ83uUvUFPWyHH+lP6hlRuhSY8=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "pokerth-1.1.2.patch";
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/pokerth-1.1.2.patch?h=pokerth&id=7734029cf9c6ef58f42ed873e1b9c3c19eb1df3b";
-      hash = "sha256-we2UOCFF5J/Wlji/rJeCHDu/dNsUU+R+bTw83AmvDxs=";
-    })
-    (fetchpatch {
-      name = "pokerth-1.1.2.patch.2019";
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/pokerth-1.1.2.patch.2019?h=pokerth&id=7734029cf9c6ef58f42ed873e1b9c3c19eb1df3b";
-      hash = "sha256-m6uFPmPC3T9kV7EI1p33vQSi0d/w+YCH0dKjviAphMY=";
-    })
-    (fetchpatch {
-      name = "pokerth-1.1.2.patch.2020";
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/pokerth-1.1.2.patch.2020?h=pokerth&id=7734029cf9c6ef58f42ed873e1b9c3c19eb1df3b";
-      hash = "sha256-I2qrgLGSMvFDHyUZFWGPGnuecZ914NBf2uGK02X/wOg=";
-    })
-  ];
+  postPatch =
+    lib.optionalString isClient ''
+      # Keep the current QML client and its resources in the client install component.
+      substituteInPlace src/gui/qt6-qml/CMakeLists.txt \
+        --replace-fail \
+          'install(TARGETS pokerth_qml-client DESTINATION bin OPTIONAL)' \
+          'install(TARGETS pokerth_qml-client DESTINATION bin OPTIONAL COMPONENT pokerth_client)' \
+        --replace-fail \
+          'install(DIRECTORY ../../../data DESTINATION share/pokerth)' \
+          'install(DIRECTORY ../../../data DESTINATION share/pokerth COMPONENT pokerth_client)' \
+        --replace-fail \
+          'install(FILES ../../../pokerth_qml.desktop DESTINATION share/applications)' \
+          'install(FILES ../../../pokerth_qml.desktop DESTINATION share/applications COMPONENT pokerth_client)' \
+        --replace-fail \
+          'install(FILES ../../../pokerth.png DESTINATION share/pixmaps)' \
+          'install(FILES ../../../pokerth.png DESTINATION share/pixmaps COMPONENT pokerth_client)'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # nixpkgs protobuf propagates abseil properly; skip explicit
+      # find_package which would also require unavailable utf8_range
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'elseif(APPLE)' 'elseif(FALSE)'
 
-  postPatch = ''
-    for f in *.pro; do
-      substituteInPlace $f \
-        --replace '$$'{PREFIX}/include/libircclient ${libircclient.dev}/include/libircclient \
-        --replace 'LIB_DIRS =' 'LIB_DIRS = ${boost.out}/lib' \
-        --replace /opt/gsasl ${gsasl}
-    done
-  '';
+      # Boost lexical_cast + enums fails under Apple Clang due to strict
+      # constexpr rules. Cast GameState to int before lexical_cast.
+      substituteInPlace src/engine/log.cpp \
+        --replace-fail \
+          'boost::lexical_cast<string>(currentRound)' \
+          'boost::lexical_cast<string>(static_cast<int>(currentRound))'
+      substituteInPlace src/gui/qt/gametable/log/guilog.cpp \
+        --replace-fail \
+          'boost::lexical_cast<std::string>(GAME_STATE_PREFLOP)' \
+          'boost::lexical_cast<std::string>(static_cast<int>(GAME_STATE_PREFLOP))'
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isDarwin && isServer) ''
+      # Server compiles convhelper.cpp which uses iconv (not in glibc on macOS)
+      substituteInPlace src/CMakeLists.txt \
+        --replace-fail \
+          'target_link_libraries(pokerth_dedicated_server PRIVATE Qt6::Xml Qt6::Sql)' \
+          'target_link_libraries(pokerth_dedicated_server PRIVATE "-liconv" Qt6::Xml Qt6::Sql)'
+    '';
 
   nativeBuildInputs = [
-    qt5.qmake
-    qt5.wrapQtAppsHook
+    cmake
+    qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && isClient) [
+    makeWrapper
+  ];
+
+  # On macOS, QT_PLUGIN_PATH is not read by Qt6! only
+  # QT_QPA_PLATFORM_PLUGIN_PATH works for platform plugin discovery.
+  # Adding qtbase/bin to PATH also enables the PATH-based plugin path
+  # derivation from the nixpkgs qtbase patch.
+  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--prefix QT_QPA_PLATFORM_PLUGIN_PATH : ${qt6.qtbase}/lib/qt-6/plugins/platforms"
+    "--prefix PATH : ${qt6.qtbase}/bin"
   ];
 
   buildInputs = [
-    SDL
-    SDL_mixer
     boost
-    curl
-    gsasl
-    libgcrypt
-    libircclient
+    openssl
     protobuf
-    qt5.qtbase
-    sqlite
-    tinyxml
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtmultimedia
+    qt6.qtsvg
+    qt6.qtwebsockets
+    qt6.qttools
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    abseil-cpp
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && isServer) [
+    libiconv # server compiles convhelper.cpp which needs iconv
   ];
 
-  qmakeFlags = [
-    "CONFIG+=${target}"
-    "pokerth.pro"
-  ];
+  buildFlags = [ (if isClient then "pokerth_qml-client" else "pokerth_dedicated_server") ];
+
+  installPhase = ''
+    runHook preInstall
+    cmake --install . --component ${if isClient then "pokerth_client" else "pokerth_dedicated_server"}
+    ${lib.optionalString isClient ''
+      substituteInPlace "$out/share/applications/pokerth_qml.desktop" \
+        --replace-fail \
+          'Exec=env QT_SCALE_FACTOR=1 QT_PLUGIN_PATH=/usr/lib/x86_64-linux-gnu/qt6/plugins QML_IMPORT_PATH=/usr/lib/x86_64-linux-gnu/qt6/qml pokerth_qml-client' \
+          'Exec=env QT_SCALE_FACTOR=1 pokerth_client' \
+        --replace-fail \
+          'StartupWMClass=pokerth_qml-client' \
+          'StartupWMClass=pokerth_client'
+      # The legacy Widgets desktop entry is also installed by upstream; publish
+      # only the current QML entry and use the conventional application name.
+      rm "$out/share/applications/pokerth.desktop"
+      mv "$out/share/applications/pokerth_qml.desktop" "$out/share/applications/pokerth.desktop"
+      mv "$out/bin/pokerth_qml-client" "$out/bin/pokerth_client"
+    ''}
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin && isClient) ''
+    appName="PokerTH"
+    appBundle="$out/Applications/$appName.app"
+    appContents="$appBundle/Contents"
+    appMacOS="$appContents/MacOS"
+    appResources="$appContents/Resources"
+
+    mkdir -p "$appMacOS" "$appResources"
 
-  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL}/include/SDL";
+    # Extract the current Info.plist template from upstream's shared bundle helper.
+    awk '/cat > .*Info.plist.*<<EOF/ { found=1; next } /^EOF$/ && found { exit } found { print }' \
+      "$src/build_macos_common.sh" > "$appContents/Info.plist"
+
+    substituteInPlace "$appContents/Info.plist" \
+      --replace-fail '$APP_NAME' "$appName" \
+      --replace-fail '$BUNDLE_ID' 'net.pokerth.PokerTH' \
+      --replace-fail '$VERSION' '${finalAttrs.version}'
+
+    # Move the cmake-installed binary into the app bundle
+    mv "$out/bin/pokerth_client" "$appMacOS/$appName"
+
+    # pokerth.icns is tracked in git at repo root
+    cp "$src/pokerth.icns" "$appResources/"
+
+    # Data directory (gfx, sounds, fonts, stylesheets, translations) — already
+    # installed to $out/share/pokerth/data by cmake.  Symlink into the bundle so
+    # the macOS code path (../Resources/data/) in qthelper.cpp finds it.
+    ln -s "$out/share/pokerth/data" "$appResources/data"
+
+    # CLI entry points both pointing to the app bundle binary
+    makeWrapper "$appMacOS/$appName" "$out/bin/pokerth_client"
+    makeWrapper "$appMacOS/$appName" "$out/bin/pokerth"
+  '';
+
+  postFixup = lib.optionalString (stdenv.hostPlatform.isDarwin && isClient) ''
+    # Finder launches the bundle executable directly, outside the wrappers
+    # created for the CLI entry points in $out/bin.
+    wrapQtApp "$out/Applications/PokerTH.app/Contents/MacOS/PokerTH"
+  '';
 
   meta = {
     homepage = "https://www.pokerth.net";
-    description = "Poker game ${target}";
-    mainProgram = "pokerth";
-    license = lib.licenses.gpl3;
+    description = if isClient then "Poker game client" else "Poker game dedicated server";
+    mainProgram = if isClient then "pokerth_client" else "pokerth_dedicated_server";
+    license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       obadz
       philocalyst
     ];
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    changelog = "https://github.com/pokerth/pokerth/blob/v${finalAttrs.version}/ChangeLog";
   };
 })
