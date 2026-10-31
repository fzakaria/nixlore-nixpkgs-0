From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple64: drop
Date: Sat, 31 Oct 2026 02:44:49 +0000
Message-ID: <581238.patch.2633787dd416@nixpkgs.nixlore.dev>
In-Reply-To: <581238@nixpkgs.nixlore.dev>
References: <581238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581238/commits/2633787dd416c100c75ce49f4fa34dadd82f4e8c
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-official-server-error-message.patch   |  15 ---
 .../simple64/dont-use-vosk-and-discord.patch  |  37 ------
 pkgs/by-name/si/simple64/package.nix          | 123 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 4 files changed, 1 insertion(+), 175 deletions(-)
 delete mode 100644 pkgs/by-name/si/simple64/add-official-server-error-message.patch
 delete mode 100644 pkgs/by-name/si/simple64/dont-use-vosk-and-discord.patch
 delete mode 100644 pkgs/by-name/si/simple64/package.nix

diff --git a/pkgs/by-name/si/simple64/add-official-server-error-message.patch b/pkgs/by-name/si/simple64/add-official-server-error-message.patch
deleted file mode 100644
index 7d37e33c11d1..000000000000
--- a/pkgs/by-name/si/simple64/add-official-server-error-message.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/simple64-gui/netplay/joinroom.cpp b/simple64-gui/netplay/joinroom.cpp
-index 3b5c34e..68b46f2 100644
---- a/simple64-gui/netplay/joinroom.cpp
-+++ b/simple64-gui/netplay/joinroom.cpp
-@@ -308,7 +308,9 @@ void JoinRoom::processTextMessage(QString message)
-         }
-         else
-         {
--            msgBox.setText(json.value("message").toString());
-+            QString msg = json.value("message").toString();
-+            if(msg == "Bad authentication code") msg += "<br>Note: using the official netplay servers is not allowed on unofficial builds.<br>You can host your own server with `simple64-netplay-server`";
-+            msgBox.setText(msg);
-             msgBox.exec();
-         }
-     }
diff --git a/pkgs/by-name/si/simple64/dont-use-vosk-and-discord.patch b/pkgs/by-name/si/simple64/dont-use-vosk-and-discord.patch
deleted file mode 100644
index 69d595cc428a..000000000000
--- a/pkgs/by-name/si/simple64/dont-use-vosk-and-discord.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/build.sh b/build.sh
-index 254a90d..e2d26cf 100644
---- a/build.sh
-+++ b/build.sh
-@@ -77,7 +77,7 @@ cmake -G Ninja -DCMAKE_BUILD_TYPE="${RELEASE_TYPE}" ..
- cmake --build .
- cp simple64-video-parallel.* "${install_dir}"
- 
--if [[ ! -d "${base_dir}/discord" ]]; then
-+if false; then
-   echo "Downloading Discord SDK"
-   mkdir -p "${base_dir}/discord"
-   cd "${base_dir}/discord"
-@@ -86,7 +86,7 @@ if [[ ! -d "${base_dir}/discord" ]]; then
-   rm discord_game_sdk.zip
- fi
- 
--if [[ ! -d "${base_dir}/vosk" ]]; then
-+if false; then
-   mkdir -p "${base_dir}/vosk"
-   cd "${base_dir}/vosk"
-   if [[ ${UNAME} == *"MINGW64"* ]]; then
-@@ -156,14 +156,6 @@ if [[ ${UNAME} == *"MINGW64"* ]]; then
-   cp -v "${base_dir}/7z/x64/7za.exe" "${install_dir}"
-   cp -v "${base_dir}/discord/lib/x86_64/discord_game_sdk.dll" "${install_dir}"
-   cp -v "${base_dir}/vosk/libvosk.dll" "${install_dir}/vosk.dll"
--else
--  cp "${base_dir}/vosk/libvosk.so" "${install_dir}"
--  if [[ "${PLATFORM}" == "aarch64" ]]; then
--    my_os=linux_aarch64
--  else
--    my_os=linux_x86_64
--    cp "${base_dir}/discord/lib/x86_64/discord_game_sdk.so" "${install_dir}/libdiscord_game_sdk.so"
--  fi
- fi
- 
- if [[ "$1" == "zip" ]]; then
diff --git a/pkgs/by-name/si/simple64/package.nix b/pkgs/by-name/si/simple64/package.nix
deleted file mode 100644
index c393ebb4a1b7..000000000000
--- a/pkgs/by-name/si/simple64/package.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  writeShellScriptBin,
-  cmake,
-  ninja,
-  pkg-config,
-  makeWrapper,
-  zlib,
-  libpng,
-  SDL2,
-  SDL2_net,
-  hidapi,
-  qt6,
-  vulkan-loader,
-  makeDesktopItem,
-  copyDesktopItems,
-}:
-
-let
-  cheats-json = fetchurl {
-    url = "https://raw.githubusercontent.com/simple64/cheat-parser/87963b7aca06e0d4632b66bc5ffe7d6b34060f4f/cheats.json";
-    hash = "sha256-rS/4Mdi+18C2ywtM5nW2XaJkC1YnKZPc4YdQ3mCfESU=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "simple64";
-  version = "2024.12.1";
-
-  src = fetchFromGitHub {
-    owner = "simple64";
-    repo = "simple64";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-rvoUyvhpbibXbAreu6twTeeVRTCbhJiJuyKaJz0uT5k=";
-  };
-
-  patches = [
-    ./dont-use-vosk-and-discord.patch
-    ./add-official-server-error-message.patch
-  ];
-
-  postPatch = ''
-    cp ${cheats-json} cheats.json
-  '';
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [
-    qt6.wrapQtAppsHook
-    cmake
-    ninja
-    pkg-config
-    makeWrapper
-    copyDesktopItems
-    # fake git command for version info generator
-    (writeShellScriptBin "git" "echo ${finalAttrs.src.rev}")
-  ];
-
-  buildInputs = [
-    zlib
-    libpng
-    SDL2
-    SDL2_net
-    hidapi
-    qt6.qtbase
-    qt6.qtwebsockets
-    qt6.qtwayland
-  ];
-
-  dontUseCmakeConfigure = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    sh build.sh
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/simple64 $out/bin
-    cp -r simple64/* $out/share/simple64
-
-    install -Dm644 ./simple64-gui/icons/simple64.svg -t $out/share/icons/hicolor/scalable/apps/
-
-    patchelf $out/share/simple64/simple64-gui \
-      --add-needed libvulkan.so.1 --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
-
-    ln -s $out/share/simple64/simple64-gui $out/bin/simple64-gui
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "simple64";
-      desktopName = "simple64";
-      genericName = "Nintendo 64 Emulator";
-      exec = "simple64-gui";
-      mimeTypes = [ "application/x-n64-rom" ];
-      icon = "simple64";
-      terminal = false;
-      categories = [
-        "Game"
-        "Emulator"
-      ];
-    })
-  ];
-
-  meta = {
-    description = "Easy to use N64 emulator";
-    homepage = "https://simple64.github.io";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "simple64-gui";
-    maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e0e9acfa280a..859d8577ed7e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2467,6 +2467,7 @@ mapAliases {
   signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
   silver-searcher = throw "'silver-searcher' has been removed as it has seen no development since 2020 and is stuck on the obsolete pcre library. Consider using 'silver-searcher-ng', which is a fork with support for PCRE2.";
   silverbullet-cli = lib.warnOnInstantiate "'silverbullet-cli' has been merged with 'silverbullet'. This package is now redundant." silverbullet; # Added 2026-10-28
+  simple64 = throw "'simple64' has been removed as it is archived and unmaintained upstream. Consider using 'gopher64' or 'rmg' instead."; # Added 2026-10-31
   simple64-netplay-server = gopher64-netplay-server; # Added 2026-08-01
   simple-mtpfs = throw "'simple-mtpfs has been removed because it is unmaintained upstream.'"; # Added 2026-07-30
   simpleBluez = warnAlias "'simpleBluez' has been renamed to 'simplebluez'" simplebluez; # Added 2026-02-18
