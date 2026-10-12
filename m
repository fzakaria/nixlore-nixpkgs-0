From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/jellyfin-rpc: refactor outdated package
Date: Mon, 12 Oct 2026 08:02:39 +0000
Message-ID: <573095.patch.1dd8f338c767@nixpkgs.nixlore.dev>
In-Reply-To: <573095@nixpkgs.nixlore.dev>
References: <573095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573095/commits/1dd8f338c767471587c197fa968ca9ccec9ff21e
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: en <54501296+2hexed@users.noreply.github.com>
---
 pkgs/by-name/je/jellyfin-rpc/package.nix | 162 +++++++++++++++++++++++
 1 file changed, 162 insertions(+)
 create mode 100644 pkgs/by-name/je/jellyfin-rpc/package.nix

diff --git a/pkgs/by-name/je/jellyfin-rpc/package.nix b/pkgs/by-name/je/jellyfin-rpc/package.nix
new file mode 100644
index 000000000000..2ed8482d23b4
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin-rpc/package.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  autoPatchelfHook,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  xkeyboard_config,
+  libGL,
+  libxkbcommon,
+  fontconfig,
+  freetype,
+  wayland,
+  libx11,
+  libxcursor,
+  libxrandr,
+  libxi,
+  libxext,
+  libxrender,
+  libxcb,
+  zlib,
+  glibc,
+}:
+
+let
+  pname = "jellyfin-rpc";
+  version = "1.12.0";
+
+  selectSystem =
+    {
+      x86_64-linux = {
+        target = "linux-x86_64";
+        hash = "sha256-fuPBnhl3rHVk03dKVaEDIaTR4fVnrN68vywye00flU0=";
+      };
+      x86_64-darwin = {
+        target = "macos-amd64";
+        hash = "sha256-PxpKHaX176Vk03dKVaEDIaTR4fVnrN68vywye00flU0=";
+      };
+      aarch64-darwin = {
+        target = "macos-arm64";
+        hash = "sha256-URAkRXiV/Ka313WVDurS/T9Pbe3wo2RHvD//C76DTwk=";
+      };
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");
+
+  appIcon = fetchurl {
+    url = "https://raw.githubusercontent.com/kennethsible/jellyfin-rpc/main/images/icon.png";
+    hash = "sha256-PPJNNlOfEyOvQMz0+DuNpCJSnwUzXlo1i8aHxUwCN+I=";
+  };
+
+  srcZip = fetchurl {
+    url = "https://github.com/kennethsible/jellyfin-rpc/releases/download/v${version}/jellyfin-rpc-${version}-${selectSystem.target}.zip";
+    hash = selectSystem.hash;
+  };
+
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = srcZip;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    unzip
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+    copyDesktopItems
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+    glibc
+    zlib
+    xkeyboard_config
+    libGL
+    libxkbcommon
+    fontconfig
+    freetype
+    wayland
+    libx11
+    libxcursor
+    libxrandr
+    libxi
+    libxext
+    libxrender
+    libxcb
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "jellyfin-rpc";
+      exec = "jellyfin-rpc";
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
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/opt/jellyfin-rpc
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+
+    cp -r * $out/opt/jellyfin-rpc/
+    cp ${appIcon} $out/share/icons/hicolor/512x512/apps/jellyfin-rpc.png
+
+    EXEPATH=$(find $out/opt/jellyfin-rpc -maxdepth 2 -type f \( -name "*.AppImage" -o -name "jellyfin-rpc" -o -name "jellyfin_rpc" \) | head -n 1)
+
+    if [ -n "$EXEPATH" ]; then
+      chmod +x "$EXEPATH"
+
+      makeWrapper "$EXEPATH" $out/bin/jellyfin-rpc \
+        --set XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
+        --set FONTCONFIG_FILE "${fontconfig.out}/etc/fonts/fonts.conf" \
+        --prefix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+            libGL
+            libxkbcommon
+            fontconfig
+            freetype
+            wayland
+            libx11
+            libxcursor
+            libxrandr
+            libxi
+            libxext
+            libxrender
+            libxcb
+          ]
+        }"
+    else
+      echo "Error: Binary not found in release archive!"
+      exit 1
+    fi
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    mainProgram = "jellyfin-rpc";
+    description = "Discord RPC for Jellyfin that displays what you're watching or listening to";
+    homepage = "https://github.com/kennethsible/jellyfin-rpc";
+    license = licenses.mit;
+    maintainers = with maintainers; [ _2hexed ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+}
