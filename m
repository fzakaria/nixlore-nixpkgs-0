From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] streamlink-twitch-gui-bin: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:17 +0000
Message-ID: <514031.patch.10a60d825af3@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/10a60d825af3fe1480faedc2ddab20e9ff220ee9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/streamlink-twitch-gui/bin.nix       | 159 ------------------
 .../st/streamlink-twitch-gui-bin/package.nix  | 159 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 159 insertions(+), 161 deletions(-)
 delete mode 100644 pkgs/applications/video/streamlink-twitch-gui/bin.nix
 create mode 100644 pkgs/by-name/st/streamlink-twitch-gui-bin/package.nix

diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
deleted file mode 100644
index 006b2635f597..000000000000
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ /dev/null
@@ -1,159 +0,0 @@
-{
-  autoPatchelfHook,
-  fetchurl,
-  lib,
-  copyDesktopItems,
-  makeDesktopItem,
-  makeWrapper,
-  stdenv,
-  wrapGAppsHook3,
-  at-spi2-core,
-  atk,
-  alsa-lib,
-  cairo,
-  cups,
-  dbus,
-  expat,
-  gcc-unwrapped,
-  gdk-pixbuf,
-  glib,
-  pango,
-  gtk3-x11,
-  libudev0-shim,
-  libuuid,
-  libgbm,
-  nss,
-  nspr,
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
-  streamlink,
-}:
-let
-  basename = "streamlink-twitch-gui";
-  runtimeLibs = lib.makeLibraryPath [
-    gtk3-x11
-    libudev0-shim
-  ];
-  runtimeBins = lib.makeBinPath [ streamlink ];
-
-in
-stdenv.mkDerivation rec {
-  pname = "${basename}-bin";
-  version = "2.5.3";
-
-  src =
-    {
-      x86_64-linux = fetchurl {
-        url = "https://github.com/streamlink/${basename}/releases/download/v${version}/${basename}-v${version}-linux64.tar.gz";
-        hash = "sha256-ue5Ehj/dLOIJNJVq0Pd6EbA1hkVPz5m+3chVvEXaH6U=";
-      };
-      i686-linux = fetchurl {
-        url = "https://github.com/streamlink/${basename}/releases/download/v${version}/${basename}-v${version}-linux32.tar.gz";
-        hash = "sha256-y252QhVsRakngdApOHgegMMhs61KTxL9gfPjBjaSKOI=";
-      };
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  nativeBuildInputs = [
-    at-spi2-core
-    atk
-    alsa-lib
-    autoPatchelfHook
-    cairo
-    copyDesktopItems
-    cups.lib
-    dbus.lib
-    expat
-    gcc-unwrapped
-    gdk-pixbuf
-    glib
-    pango
-    gtk3-x11
-    libgbm
-    nss
-    nspr
-    libuuid
-    libx11
-    libxcb
-    libxcomposite
-    libxcursor
-    libxdamage
-    libxext
-    libxfixes
-    libxi
-    libxrandr
-    libxrender
-    libxscrnsaver
-    libxtst
-    makeWrapper
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [ streamlink ];
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/{bin,opt/${basename},share}
-
-    # Install all files, remove unnecessary ones
-    cp -a . $out/opt/${basename}/
-    rm -r $out/opt/${basename}/{{add,remove}-menuitem.sh,credits.html,icons/}
-    ln -s $out/opt/${basename}/${basename} $out/bin/
-    for res in 16 32 48 64 128 256; do
-      install -Dm644 \
-        icons/icon-"$res".png \
-        $out/share/icons/hicolor/"$res"x"$res"/apps/${basename}.png
-    done
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --add-flags "--no-version-check" \
-      --prefix LD_LIBRARY_PATH : ${runtimeLibs} \
-      --prefix PATH : ${runtimeBins}
-    )
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = basename;
-      exec = basename;
-      icon = basename;
-      desktopName = "Streamlink Twitch GUI";
-      genericName = meta.description;
-      categories = [
-        "AudioVideo"
-        "Network"
-      ];
-    })
-  ];
-
-  meta = {
-    description = "Twitch.tv browser for Streamlink";
-    longDescription = "Browse Twitch.tv and watch streams in your videoplayer of choice";
-    homepage = "https://streamlink.github.io/streamlink-twitch-gui/";
-    downloadPage = "https://github.com/streamlink/streamlink-twitch-gui/releases";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.mit;
-    mainProgram = "streamlink-twitch-gui";
-    maintainers = [ ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-  };
-}
diff --git a/pkgs/by-name/st/streamlink-twitch-gui-bin/package.nix b/pkgs/by-name/st/streamlink-twitch-gui-bin/package.nix
new file mode 100644
index 000000000000..006b2635f597
--- /dev/null
+++ b/pkgs/by-name/st/streamlink-twitch-gui-bin/package.nix
@@ -0,0 +1,159 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  stdenv,
+  wrapGAppsHook3,
+  at-spi2-core,
+  atk,
+  alsa-lib,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  gcc-unwrapped,
+  gdk-pixbuf,
+  glib,
+  pango,
+  gtk3-x11,
+  libudev0-shim,
+  libuuid,
+  libgbm,
+  nss,
+  nspr,
+  libxtst,
+  libxscrnsaver,
+  libxrender,
+  libxrandr,
+  libxi,
+  libxfixes,
+  libxext,
+  libxdamage,
+  libxcursor,
+  libxcomposite,
+  libx11,
+  libxcb,
+  streamlink,
+}:
+let
+  basename = "streamlink-twitch-gui";
+  runtimeLibs = lib.makeLibraryPath [
+    gtk3-x11
+    libudev0-shim
+  ];
+  runtimeBins = lib.makeBinPath [ streamlink ];
+
+in
+stdenv.mkDerivation rec {
+  pname = "${basename}-bin";
+  version = "2.5.3";
+
+  src =
+    {
+      x86_64-linux = fetchurl {
+        url = "https://github.com/streamlink/${basename}/releases/download/v${version}/${basename}-v${version}-linux64.tar.gz";
+        hash = "sha256-ue5Ehj/dLOIJNJVq0Pd6EbA1hkVPz5m+3chVvEXaH6U=";
+      };
+      i686-linux = fetchurl {
+        url = "https://github.com/streamlink/${basename}/releases/download/v${version}/${basename}-v${version}-linux32.tar.gz";
+        hash = "sha256-y252QhVsRakngdApOHgegMMhs61KTxL9gfPjBjaSKOI=";
+      };
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [
+    at-spi2-core
+    atk
+    alsa-lib
+    autoPatchelfHook
+    cairo
+    copyDesktopItems
+    cups.lib
+    dbus.lib
+    expat
+    gcc-unwrapped
+    gdk-pixbuf
+    glib
+    pango
+    gtk3-x11
+    libgbm
+    nss
+    nspr
+    libuuid
+    libx11
+    libxcb
+    libxcomposite
+    libxcursor
+    libxdamage
+    libxext
+    libxfixes
+    libxi
+    libxrandr
+    libxrender
+    libxscrnsaver
+    libxtst
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [ streamlink ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,opt/${basename},share}
+
+    # Install all files, remove unnecessary ones
+    cp -a . $out/opt/${basename}/
+    rm -r $out/opt/${basename}/{{add,remove}-menuitem.sh,credits.html,icons/}
+    ln -s $out/opt/${basename}/${basename} $out/bin/
+    for res in 16 32 48 64 128 256; do
+      install -Dm644 \
+        icons/icon-"$res".png \
+        $out/share/icons/hicolor/"$res"x"$res"/apps/${basename}.png
+    done
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --add-flags "--no-version-check" \
+      --prefix LD_LIBRARY_PATH : ${runtimeLibs} \
+      --prefix PATH : ${runtimeBins}
+    )
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = basename;
+      exec = basename;
+      icon = basename;
+      desktopName = "Streamlink Twitch GUI";
+      genericName = meta.description;
+      categories = [
+        "AudioVideo"
+        "Network"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Twitch.tv browser for Streamlink";
+    longDescription = "Browse Twitch.tv and watch streams in your videoplayer of choice";
+    homepage = "https://streamlink.github.io/streamlink-twitch-gui/";
+    downloadPage = "https://github.com/streamlink/streamlink-twitch-gui/releases";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.mit;
+    mainProgram = "streamlink-twitch-gui";
+    maintainers = [ ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71a70066814b..7e0171195d70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7101,8 +7101,6 @@ with pkgs;
 
   stlink-gui = callPackage ../by-name/st/stlink/package.nix { withGUI = true; };
 
-  streamlink-twitch-gui-bin = callPackage ../applications/video/streamlink-twitch-gui/bin.nix { };
-
   szurubooru = callPackage ../servers/web-apps/szurubooru { };
 
   tclap = tclap_1_2;
