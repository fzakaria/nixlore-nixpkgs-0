From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ripcord: move to pkgs/by-name
Date: Mon, 31 Aug 2026 15:50:32 +0000
Message-ID: <558454.patch.89c167bceb30@nixpkgs.nixlore.dev>
In-Reply-To: <558454@nixpkgs.nixlore.dev>
References: <558454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558454/commits/89c167bceb30cb4dda9095dedc2ca6d0299a19e6
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/ripcord/default.nix    | 104 ------------------
 pkgs/by-name/ri/ripcord/package.nix           | 104 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 104 insertions(+), 106 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/ripcord/default.nix
 create mode 100644 pkgs/by-name/ri/ripcord/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
deleted file mode 100644
index b8a61c93aee0..000000000000
--- a/pkgs/applications/networking/instant-messengers/ripcord/default.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeFontsConf,
-  appimageTools,
-  qt5,
-  autoPatchelfHook,
-  desktop-file-utils,
-  imagemagick,
-  twemoji-color-font,
-  xkeyboard-config,
-  libxscrnsaver,
-  libxcursor,
-  libx11,
-  libsodium,
-  libopus,
-  libGL,
-  alsa-lib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ripcord";
-  version = "0.4.29";
-
-  src =
-    let
-      appimage = fetchurl {
-        url = "https://cancel.fm/dl/Ripcord-${version}-x86_64.AppImage";
-        sha256 = "sha256-4yDLPEBDsPKWtLwdpmSyl3b5XCwLAr2/EVtNRrFmmJk=";
-        name = "${pname}-${version}.AppImage";
-      };
-    in
-    appimageTools.extract {
-      inherit pname version;
-      src = appimage;
-    };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    desktop-file-utils
-    imagemagick
-    qt5.wrapQtAppsHook
-  ];
-  buildInputs = [
-    libsodium
-    libopus
-    libGL
-    alsa-lib
-    qt5.qtbase
-    qt5.qtsvg
-    qt5.qtmultimedia
-    qt5.qtwebsockets
-    qt5.qtimageformats
-    libx11
-    libxscrnsaver
-    libxcursor
-    xkeyboard-config
-  ];
-
-  fontsConf = makeFontsConf {
-    fontDirectories = [ twemoji-color-font ];
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -r ${src}/{qt.conf,translations,twemoji.ripdb} $out
-
-    for size in 16 32 48 64 72 96 128 192 256 512 1024; do
-      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-      convert -resize "$size"x"$size" ${src}/Ripcord_Icon.png $out/share/icons/hicolor/"$size"x"$size"/apps/ripcord.png
-    done
-
-    desktop-file-install --dir $out/share/applications \
-      --set-key Exec --set-value ripcord \
-      --set-key Icon --set-value ripcord \
-      --set-key Comment --set-value "${meta.description}" \
-      ${src}/Ripcord.desktop
-    mv $out/share/applications/Ripcord.desktop $out/share/applications/ripcord.desktop
-
-    install -Dm755 ${src}/Ripcord $out/Ripcord
-    patchelf --replace-needed libsodium.so.18 libsodium.so $out/Ripcord
-    makeQtWrapper $out/Ripcord $out/bin/ripcord \
-      --chdir "$out" \
-      --set FONTCONFIG_FILE "${fontsConf}" \
-      --prefix LD_LIBRARY_PATH ":" "${libxcursor}/lib" \
-      --prefix QT_XKB_CONFIG_ROOT ":" "${xkeyboard-config}/share/X11/xkb" \
-      --set RIPCORD_ALLOW_UPDATES 0
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Desktop chat client for Slack and Discord";
-    homepage = "https://cancel.fm/ripcord/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    # See: https://cancel.fm/ripcord/shareware-redistribution/
-    license = lib.licenses.unfreeRedistributable;
-    maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/ri/ripcord/package.nix b/pkgs/by-name/ri/ripcord/package.nix
new file mode 100644
index 000000000000..b8a61c93aee0
--- /dev/null
+++ b/pkgs/by-name/ri/ripcord/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeFontsConf,
+  appimageTools,
+  qt5,
+  autoPatchelfHook,
+  desktop-file-utils,
+  imagemagick,
+  twemoji-color-font,
+  xkeyboard-config,
+  libxscrnsaver,
+  libxcursor,
+  libx11,
+  libsodium,
+  libopus,
+  libGL,
+  alsa-lib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ripcord";
+  version = "0.4.29";
+
+  src =
+    let
+      appimage = fetchurl {
+        url = "https://cancel.fm/dl/Ripcord-${version}-x86_64.AppImage";
+        sha256 = "sha256-4yDLPEBDsPKWtLwdpmSyl3b5XCwLAr2/EVtNRrFmmJk=";
+        name = "${pname}-${version}.AppImage";
+      };
+    in
+    appimageTools.extract {
+      inherit pname version;
+      src = appimage;
+    };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    desktop-file-utils
+    imagemagick
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libsodium
+    libopus
+    libGL
+    alsa-lib
+    qt5.qtbase
+    qt5.qtsvg
+    qt5.qtmultimedia
+    qt5.qtwebsockets
+    qt5.qtimageformats
+    libx11
+    libxscrnsaver
+    libxcursor
+    xkeyboard-config
+  ];
+
+  fontsConf = makeFontsConf {
+    fontDirectories = [ twemoji-color-font ];
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r ${src}/{qt.conf,translations,twemoji.ripdb} $out
+
+    for size in 16 32 48 64 72 96 128 192 256 512 1024; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      convert -resize "$size"x"$size" ${src}/Ripcord_Icon.png $out/share/icons/hicolor/"$size"x"$size"/apps/ripcord.png
+    done
+
+    desktop-file-install --dir $out/share/applications \
+      --set-key Exec --set-value ripcord \
+      --set-key Icon --set-value ripcord \
+      --set-key Comment --set-value "${meta.description}" \
+      ${src}/Ripcord.desktop
+    mv $out/share/applications/Ripcord.desktop $out/share/applications/ripcord.desktop
+
+    install -Dm755 ${src}/Ripcord $out/Ripcord
+    patchelf --replace-needed libsodium.so.18 libsodium.so $out/Ripcord
+    makeQtWrapper $out/Ripcord $out/bin/ripcord \
+      --chdir "$out" \
+      --set FONTCONFIG_FILE "${fontsConf}" \
+      --prefix LD_LIBRARY_PATH ":" "${libxcursor}/lib" \
+      --prefix QT_XKB_CONFIG_ROOT ":" "${xkeyboard-config}/share/X11/xkb" \
+      --set RIPCORD_ALLOW_UPDATES 0
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Desktop chat client for Slack and Discord";
+    homepage = "https://cancel.fm/ripcord/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    # See: https://cancel.fm/ripcord/shareware-redistribution/
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = [ ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44bcc594d450..db6b12085ca4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9108,8 +9108,6 @@ with pkgs;
 
   ringboard-wayland = callPackage ../by-name/ri/ringboard/package.nix { displayServer = "wayland"; };
 
-  ripcord = callPackage ../applications/networking/instant-messengers/ripcord { };
-
   inherit (callPackage ../applications/networking/cluster/rke2 { })
     rke2_1_33
     rke2_1_34
