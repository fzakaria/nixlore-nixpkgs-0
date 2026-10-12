From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/jellyfin-rpc: rebuild via source
Date: Mon, 12 Oct 2026 08:02:40 +0000
Message-ID: <573095.patch.ee8689b0fa4b@nixpkgs.nixlore.dev>
In-Reply-To: <573095@nixpkgs.nixlore.dev>
References: <573095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573095/commits/ee8689b0fa4bcdf28da6e8e4110b73ad1761abc2
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Implement Nix package definition for jellyfin-rpc
- Define source fetching and required dependencies (aiohttp, pyside6, etc)
- Configure build system using hatchling and native qt6 inputs
- Add post-install steps to copy icons and create the GUI entry point
- Define desktop item for jellyfin-rpc
---
 pkgs/by-name/je/jellyfin-rpc/package.nix      | 162 ------------------
 .../ke/kennethsible-jellyfin-rpc/package.nix  | 108 ++++++++++++
 2 files changed, 108 insertions(+), 162 deletions(-)
 delete mode 100644 pkgs/by-name/je/jellyfin-rpc/package.nix
 create mode 100644 pkgs/by-name/ke/kennethsible-jellyfin-rpc/package.nix

diff --git a/pkgs/by-name/je/jellyfin-rpc/package.nix b/pkgs/by-name/je/jellyfin-rpc/package.nix
deleted file mode 100644
index 2ed8482d23b4..000000000000
--- a/pkgs/by-name/je/jellyfin-rpc/package.nix
+++ /dev/null
@@ -1,162 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  autoPatchelfHook,
-  makeWrapper,
-  copyDesktopItems,
-  makeDesktopItem,
-  xkeyboard_config,
-  libGL,
-  libxkbcommon,
-  fontconfig,
-  freetype,
-  wayland,
-  libx11,
-  libxcursor,
-  libxrandr,
-  libxi,
-  libxext,
-  libxrender,
-  libxcb,
-  zlib,
-  glibc,
-}:
-
-let
-  pname = "jellyfin-rpc";
-  version = "1.12.0";
-
-  selectSystem =
-    {
-      x86_64-linux = {
-        target = "linux-x86_64";
-        hash = "sha256-fuPBnhl3rHVk03dKVaEDIaTR4fVnrN68vywye00flU0=";
-      };
-      x86_64-darwin = {
-        target = "macos-amd64";
-        hash = "sha256-PxpKHaX176Vk03dKVaEDIaTR4fVnrN68vywye00flU0=";
-      };
-      aarch64-darwin = {
-        target = "macos-arm64";
-        hash = "sha256-URAkRXiV/Ka313WVDurS/T9Pbe3wo2RHvD//C76DTwk=";
-      };
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");
-
-  appIcon = fetchurl {
-    url = "https://raw.githubusercontent.com/kennethsible/jellyfin-rpc/main/images/icon.png";
-    hash = "sha256-PPJNNlOfEyOvQMz0+DuNpCJSnwUzXlo1i8aHxUwCN+I=";
-  };
-
-  srcZip = fetchurl {
-    url = "https://github.com/kennethsible/jellyfin-rpc/releases/download/v${version}/jellyfin-rpc-${version}-${selectSystem.target}.zip";
-    hash = selectSystem.hash;
-  };
-
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  src = srcZip;
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    unzip
-    makeWrapper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    autoPatchelfHook
-    copyDesktopItems
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    stdenv.cc.cc.lib
-    glibc
-    zlib
-    xkeyboard_config
-    libGL
-    libxkbcommon
-    fontconfig
-    freetype
-    wayland
-    libx11
-    libxcursor
-    libxrandr
-    libxi
-    libxext
-    libxrender
-    libxcb
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "jellyfin-rpc";
-      exec = "jellyfin-rpc";
-      icon = "jellyfin-rpc";
-      comment = "Discord Rich Presence client for Jellyfin";
-      desktopName = "Jellyfin RPC";
-      categories = [
-        "Utility"
-        "Network"
-      ];
-    })
-  ];
-
-  sourceRoot = ".";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/opt/jellyfin-rpc
-    mkdir -p $out/share/icons/hicolor/512x512/apps
-
-    cp -r * $out/opt/jellyfin-rpc/
-    cp ${appIcon} $out/share/icons/hicolor/512x512/apps/jellyfin-rpc.png
-
-    EXEPATH=$(find $out/opt/jellyfin-rpc -maxdepth 2 -type f \( -name "*.AppImage" -o -name "jellyfin-rpc" -o -name "jellyfin_rpc" \) | head -n 1)
-
-    if [ -n "$EXEPATH" ]; then
-      chmod +x "$EXEPATH"
-
-      makeWrapper "$EXEPATH" $out/bin/jellyfin-rpc \
-        --set XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
-        --set FONTCONFIG_FILE "${fontconfig.out}/etc/fonts/fonts.conf" \
-        --prefix LD_LIBRARY_PATH : "${
-          lib.makeLibraryPath [
-            libGL
-            libxkbcommon
-            fontconfig
-            freetype
-            wayland
-            libx11
-            libxcursor
-            libxrandr
-            libxi
-            libxext
-            libxrender
-            libxcb
-          ]
-        }"
-    else
-      echo "Error: Binary not found in release archive!"
-      exit 1
-    fi
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    mainProgram = "jellyfin-rpc";
-    description = "Discord RPC for Jellyfin that displays what you're watching or listening to";
-    homepage = "https://github.com/kennethsible/jellyfin-rpc";
-    license = licenses.mit;
-    maintainers = with maintainers; [ _2hexed ];
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
-  };
-}
diff --git a/pkgs/by-name/ke/kennethsible-jellyfin-rpc/package.nix b/pkgs/by-name/ke/kennethsible-jellyfin-rpc/package.nix
new file mode 100644
index 000000000000..eccf2b134165
--- /dev/null
+++ b/pkgs/by-name/ke/kennethsible-jellyfin-rpc/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+  qt6,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "kennethsible-jellyfin-rpc";
+  version = "1.12.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kennethsible";
+    repo = "jellyfin-rpc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BHYROPejvLouxFbUluO4R2G/Ja6igd4uMWNf1FTLKLw=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ copyDesktopItems ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    aiohttp-client-cache
+    certifi
+    langcodes
+    language-data
+    pypresence
+    pyside6
+    requests
+  ];
+
+  # Upstream asks for a newer version than what we have
+  pythonRelaxDeps = [
+    "aiohttp"
+    "aiohttp-client-cache"
+    "pypresence"
+  ];
+
+  # Qt wrapping is done by the Python wrapper instead
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'hatchling>=1.32.0' 'hatchling'
+  '';
+
+  postInstall = ''
+    # Program expects its images next to the Python files
+    install -Dm644 -t $out/${python3Packages.python.sitePackages}/jellyfin_rpc \
+      images/icon.png \
+      images/icon.ico \
+      images/icon_menubar.png \
+      images/check_white.svg \
+      images/check_gray.svg
+
+    # Program only starts the GUI from its frozen bundle, so call the GUI entry point directly
+    cat > $out/bin/jellyfin-rpc-gui <<'EOF'
+    #!${python3Packages.python.interpreter}
+    from jellyfin_rpc.app import main
+
+    main()
+    EOF
+    chmod +x $out/bin/jellyfin-rpc-gui
+
+    install -Dm644 images/icon.png $out/share/icons/hicolor/1024x1024/apps/jellyfin-rpc.png
+  '';
+
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+    (makeDesktopItem {
+      name = "jellyfin-rpc";
+      exec = "jellyfin-rpc-gui";
+      icon = "jellyfin-rpc";
+      comment = "Discord Rich Presence client for Jellyfin";
+      desktopName = "Jellyfin RPC";
+      categories = [
+        "Utility"
+        "Network"
+      ];
+    })
+  ];
+
+  pythonImportsCheck = [ "jellyfin_rpc" ];
+
+  meta = {
+    description = "Discord RPC for Jellyfin that displays what you're watching or listening to";
+    homepage = "https://github.com/kennethsible/jellyfin-rpc";
+    changelog = "https://github.com/kennethsible/jellyfin-rpc/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "jellyfin-rpc";
+    maintainers = with lib.maintainers; [ _2hexed ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
