From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qqmusic: init darwin at 10.9.6.2
Date: Wed, 22 Oct 2025 08:59:06 +0000
Message-ID: <454489.patch.d09af296e4ec@nixpkgs.nixlore.dev>
In-Reply-To: <454489@nixpkgs.nixlore.dev>
References: <454489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454489/commits/d09af296e4ec4aa6d332488f618d64444a5e2816
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qq/qqmusic/darwin.nix  |  31 +++++
 pkgs/by-name/qq/qqmusic/linux.nix   | 131 +++++++++++++++++++++
 pkgs/by-name/qq/qqmusic/package.nix | 171 +++++++++++-----------------
 3 files changed, 229 insertions(+), 104 deletions(-)
 create mode 100644 pkgs/by-name/qq/qqmusic/darwin.nix
 create mode 100644 pkgs/by-name/qq/qqmusic/linux.nix

diff --git a/pkgs/by-name/qq/qqmusic/darwin.nix b/pkgs/by-name/qq/qqmusic/darwin.nix
new file mode 100644
index 000000000000..a84938c74311
--- /dev/null
+++ b/pkgs/by-name/qq/qqmusic/darwin.nix
@@ -0,0 +1,31 @@
+{
+  meta,
+  pname,
+
+  fetchurl,
+  stdenvNoCC,
+  undmg,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit meta pname;
+  version = "10.9.6.2";
+
+  src = fetchurl rec {
+    name = "QQMusicMac10.9.6Build02.dmg";
+    url = "https://web.archive.org/web/20251218055730if_/https://dldir.y.qq.com/ecosfile/music_clntupate/mac/other/${name}?sign=1766037448-Ic5zxXL1l4JLZ321-0-a3bcd6b626a906f368d2568acddcfe04";
+    hash = "sha256-aDDmKuaHOjfFw7B/+pp4e2Li/NehHKBIm5PGkRpF0uQ=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r QQMusic.app $out/Applications
+
+    runHook postInstall
+  '';
+})
diff --git a/pkgs/by-name/qq/qqmusic/linux.nix b/pkgs/by-name/qq/qqmusic/linux.nix
new file mode 100644
index 000000000000..13feb8da4cde
--- /dev/null
+++ b/pkgs/by-name/qq/qqmusic/linux.nix
@@ -0,0 +1,131 @@
+{
+  meta,
+  pname,
+
+  fetchurl,
+  stdenvNoCC,
+  autoPatchelfHook,
+  makeWrapper,
+  lib,
+  makeDesktopItem,
+  copyDesktopItems,
+  dpkg,
+
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libdbusmenu,
+  libglvnd,
+  libpulseaudio,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  pciutils,
+  udev,
+  xorg,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit meta pname;
+
+  version = "1.1.8";
+  src = fetchurl {
+    url = "https://c.y.qq.com/cgi-bin/file_redirect.fcg?bid=dldir&file=ecosfile_plink%2Fmusic_clntupate%2Flinux%2Fother%2Fqqmusic_${finalAttrs.version}_amd64.deb&sign=1-d1ca4d5c5a8369b26af88e881ba3ac544066a899dcaea29778b35c9f648e6fee-68cb7c1c";
+    name = "qqmusic.deb";
+    hash = "sha256-QtGNaow8F0FOW228DDrIk7slQMHFwJzpDSQYQ8xZN4g=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+    copyDesktopItems
+    dpkg
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    cairo
+    cups
+    dbus
+    expat
+    gdk-pixbuf
+    glib
+    gtk3
+    libdbusmenu
+    libglvnd
+    libpulseaudio
+    mesa
+    nspr
+    nss
+    pango
+    pciutils
+    udev
+    xorg.libX11
+    xorg.libxcb
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXScrnSaver
+    xorg.libXtst
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    dpkg -x $src .
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r opt/qqmusic $out/opt
+    cp -r usr/* $out/
+
+    rm -rf $out/opt/swiftshader
+    ln -sf ${libglvnd}/lib $out/opt/swiftshader
+
+    mkdir -p $out/bin
+    makeWrapper $out/opt/qqmusic $out/bin/qqmusic \
+      --argv0 "qqmusic" \
+      --add-flags "--no-sandbox" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "qqmusic";
+      desktopName = "QQMusic";
+      exec = "qqmusic %U";
+      terminal = false;
+      icon = "qqmusic";
+      startupWMClass = "qqmusic";
+      comment = "Tencent QQMusic";
+      categories = [ "AudioVideo" ];
+      extraConfig = {
+        "Name[zh_CN]" = "QQ音乐";
+        "Name[zh_TW]" = "QQ音樂";
+        "Comment[zh_CN]" = "腾讯QQ音乐";
+        "Comment[zh_TW]" = "騰訊QQ音樂";
+      };
+    })
+  ];
+})
diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index c242c0532c72..44ddf025c0f1 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -1,13 +1,18 @@
 {
   fetchurl,
-  stdenv,
+  lib,
+  stdenvNoCC,
+
+  # darwin
+  undmg,
+
+  # linux
   autoPatchelfHook,
   makeWrapper,
-  lib,
   makeDesktopItem,
   copyDesktopItems,
   dpkg,
-  # QQ Music dependencies
+
   alsa-lib,
   at-spi2-atk,
   at-spi2-core,
@@ -29,113 +34,71 @@
   udev,
   xorg,
 }:
-################################################################################
-# Mostly based on qqmusic-bin package from AUR:
-# https://aur.archlinux.org/packages/qqmusic-bin
-################################################################################
-stdenv.mkDerivation (finalAttrs: {
+let
   pname = "qqmusic";
-  version = "1.1.8";
-  src = fetchurl {
-    url = "https://c.y.qq.com/cgi-bin/file_redirect.fcg?bid=dldir&file=ecosfile_plink%2Fmusic_clntupate%2Flinux%2Fother%2Fqqmusic_${finalAttrs.version}_amd64.deb&sign=1-d1ca4d5c5a8369b26af88e881ba3ac544066a899dcaea29778b35c9f648e6fee-68cb7c1c";
-    name = "qqmusic.deb";
-    hash = "sha256-QtGNaow8F0FOW228DDrIk7slQMHFwJzpDSQYQ8xZN4g=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-    copyDesktopItems
-    dpkg
-  ];
-
-  buildInputs = [
-    alsa-lib
-    at-spi2-atk
-    at-spi2-core
-    cairo
-    cups
-    dbus
-    expat
-    gdk-pixbuf
-    glib
-    gtk3
-    libdbusmenu
-    libglvnd
-    libpulseaudio
-    mesa
-    nspr
-    nss
-    pango
-    pciutils
-    udev
-    xorg.libX11
-    xorg.libxcb
-    xorg.libXcomposite
-    xorg.libXcursor
-    xorg.libXdamage
-    xorg.libXext
-    xorg.libXfixes
-    xorg.libXi
-    xorg.libXrandr
-    xorg.libXrender
-    xorg.libXScrnSaver
-    xorg.libXtst
-  ];
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    dpkg -x $src .
-
-    runHook postUnpack
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -r opt/qqmusic $out/opt
-    cp -r usr/* $out/
-
-    rm -rf $out/opt/swiftshader
-    ln -sf ${libglvnd}/lib $out/opt/swiftshader
-
-    mkdir -p $out/bin
-    makeWrapper $out/opt/qqmusic $out/bin/qqmusic \
-      --argv0 "qqmusic" \
-      --add-flags "--no-sandbox" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "qqmusic";
-      desktopName = "QQMusic";
-      exec = "qqmusic %U";
-      terminal = false;
-      icon = "qqmusic";
-      startupWMClass = "qqmusic";
-      comment = "Tencent QQMusic";
-      categories = [ "AudioVideo" ];
-      extraConfig = {
-        "Name[zh_CN]" = "QQ音乐";
-        "Name[zh_TW]" = "QQ音樂";
-        "Comment[zh_CN]" = "腾讯QQ音乐";
-        "Comment[zh_TW]" = "騰訊QQ音樂";
-      };
-    })
-  ];
 
   meta = {
-    maintainers = with lib.maintainers; [ xddxdd ];
+    maintainers = with lib.maintainers; [
+      prince213
+      xddxdd
+    ];
     description = "Tencent QQ Music";
     homepage = "https://y.qq.com/";
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "qqmusic";
   };
-})
+in
+if stdenvNoCC.hostPlatform.isDarwin then
+  import ./darwin.nix {
+    inherit
+      meta
+      pname
+
+      fetchurl
+      stdenvNoCC
+      undmg
+      ;
+  }
+else
+  import ./linux.nix {
+    inherit
+      meta
+      pname
+
+      autoPatchelfHook
+      copyDesktopItems
+      dpkg
+      fetchurl
+      lib
+      makeDesktopItem
+      makeWrapper
+      stdenvNoCC
+
+      alsa-lib
+      at-spi2-atk
+      at-spi2-core
+      cairo
+      cups
+      dbus
+      expat
+      gdk-pixbuf
+      glib
+      gtk3
+      libdbusmenu
+      libglvnd
+      libpulseaudio
+      mesa
+      nspr
+      nss
+      pango
+      pciutils
+      udev
+      xorg
+      ;
+  }
