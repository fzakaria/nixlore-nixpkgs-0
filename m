From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] react-native-debugger: drop
Date: Wed, 02 Sep 2026 18:36:14 +0000
Message-ID: <559235.patch.8c2c5136bb9b@nixpkgs.nixlore.dev>
In-Reply-To: <559235@nixpkgs.nixlore.dev>
References: <559235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559235/commits/8c2c5136bb9b4d29fc0063b302b44a0dc66d5927
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has seen no upstream changes since July 2023 [1] and
vendors Electron version 25, which has been EOL since December 2023 [2]
and ships with the EOL Chromium version 114 [3].

[1] https://github.com/jhen0409/react-native-debugger
[2] https://endoflife.date/electron
[3] https://www.electronjs.org/blog/electron-25-0#stack-changes
---
 .../re/react-native-debugger/package.nix      | 134 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 2 files changed, 1 insertion(+), 134 deletions(-)
 delete mode 100644 pkgs/by-name/re/react-native-debugger/package.nix

diff --git a/pkgs/by-name/re/react-native-debugger/package.nix b/pkgs/by-name/re/react-native-debugger/package.nix
deleted file mode 100644
index 21d016e33798..000000000000
--- a/pkgs/by-name/re/react-native-debugger/package.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  cairo,
-  libxtst,
-  libxscrnsaver,
-  libxrender,
-  libxrandr,
-  libxi,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcursor,
-  libxcomposite,
-  libx11,
-  libxcb,
-  gdk-pixbuf,
-  fontconfig,
-  pango,
-  atk,
-  at-spi2-atk,
-  at-spi2-core,
-  gtk3,
-  glib,
-  freetype,
-  dbus,
-  nss,
-  nspr,
-  alsa-lib,
-  cups,
-  expat,
-  udev,
-  makeDesktopItem,
-  libdrm,
-  libxkbcommon,
-  libgbm,
-  makeWrapper,
-}:
-
-let
-  rpath = lib.makeLibraryPath [
-    cairo
-    stdenv.cc.cc
-    gdk-pixbuf
-    fontconfig
-    pango
-    atk
-    gtk3
-    glib
-    freetype
-    dbus
-    nss
-    nspr
-    alsa-lib
-    cups
-    expat
-    udev
-    at-spi2-atk
-    at-spi2-core
-    libdrm
-    libxkbcommon
-    libgbm
-
-    libx11
-    libxcursor
-    libxtst
-    libxcb
-    libxext
-    libxi
-    libxdamage
-    libxrandr
-    libxcomposite
-    libxfixes
-    libxrender
-    libxscrnsaver
-  ];
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "react-native-debugger";
-  version = "0.14.0";
-  src = fetchurl {
-    url = "https://github.com/jhen0409/react-native-debugger/releases/download/v${finalAttrs.version}/rn-debugger-linux-x64.zip";
-    sha256 = "sha256-RioBe0MAR47M84aavFaTJikGsJtcZDak8Tkg3WtX2l0=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    unzip
-  ];
-  buildCommand = ''
-    shopt -s extglob
-    mkdir -p $out
-    unzip $src -d $out
-
-    mkdir $out/{lib,bin,share}
-    mv $out/{libEGL,libGLESv2,libvk_swiftshader,libffmpeg}.so $out/lib
-    mv $out/!(lib|share|bin) $out/share
-
-    patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      --set-rpath ${rpath}:$out/lib \
-      $out/share/react-native-debugger
-
-    wrapProgram $out/share/react-native-debugger \
-      --add-flags --no-sandbox
-
-    ln -s $out/share/react-native-debugger $out/bin/react-native-debugger
-
-    install -Dm644 "${finalAttrs.desktopItem}/share/applications/"* \
-      -t $out/share/applications/
-  '';
-
-  desktopItem = makeDesktopItem {
-    name = "rndebugger";
-    exec = "react-native-debugger";
-    desktopName = "React Native Debugger";
-    genericName = "React Native Debugger";
-    categories = [
-      "Development"
-      "Debugger"
-    ];
-  };
-
-  meta = {
-    homepage = "https://github.com/jhen0409/react-native-debugger";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.mit;
-    description = "Standalone app based on official debugger of React Native, and includes React Inspector / Redux DevTools";
-    mainProgram = "react-native-debugger";
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 93259ca12a60..18ce59699193 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2163,6 +2163,7 @@ mapAliases {
   rapidjson-unstable = throw "'rapidjson-unstable' has been renamed to/replaced by 'rapidjson'"; # Converted to throw 2025-10-27
   rar2fs = throw "'rar2fs' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # Added 2026-05-19
   raycast-beta = throw "'raycast-beta' has been removed because Raycast 2.0 is out of beta. Use 'raycast' instead."; # Added 2026-08-24
+  react-native-debugger = throw "'react-native-debugger' has been removed as it was unmaintained upstream and vendoring an EOL version of Electron"; # Added 2026-09-02
   react-static = throw "'react-static' has been removed due to lack of maintenance upstream"; # Added 2025-11-04
   recurseIntoAttrs = warnAlias "'recurseIntoAttrs' has been removed from pkgs, use `lib.recurseIntoAttrs` instead" lib.recurseIntoAttrs; # Added 2025-10-30
   redict = throw "'redict' has been removed due to lack of nixpkgs maintenance and a slow upstream development pace. Consider using 'valkey'."; # Added 2025-10-16
