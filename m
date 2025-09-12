From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] googleearth-pro: migrate to by-name
Date: Fri, 12 Sep 2025 14:21:02 +0000
Message-ID: <442386.patch.b319bae36b5f@nixpkgs.nixlore.dev>
In-Reply-To: <442386@nixpkgs.nixlore.dev>
References: <442386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442386/commits/b319bae36b5f333f36c28cee734854cc9c025172
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/googleearth-pro/default.nix          | 145 ------------------
 pkgs/by-name/go/googleearth-pro/package.nix   | 145 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 145 insertions(+), 147 deletions(-)
 delete mode 100644 pkgs/applications/misc/googleearth-pro/default.nix
 create mode 100644 pkgs/by-name/go/googleearth-pro/package.nix

diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
deleted file mode 100644
index 76722bdeb2e8..000000000000
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ /dev/null
@@ -1,145 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  freetype,
-  glib,
-  libGL,
-  libGLU,
-  libsm,
-
-  libxcomposite,
-  libxi,
-  libxrender,
-  libx11,
-
-  libxcb,
-  sqlite,
-  zlib,
-  fontconfig,
-  dpkg,
-  libproxy,
-  libxml2_13,
-  gst_all_1,
-  dbus,
-  makeWrapper,
-
-  cups,
-  alsa-lib,
-
-  xkeyboard-config,
-  autoPatchelfHook,
-  wrapQtAppsHook,
-}:
-let
-  arch =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      "amd64"
-    else
-      throw "Unsupported system ${stdenv.hostPlatform.system} ";
-in
-stdenv.mkDerivation rec {
-  pname = "googleearth-pro";
-  version = "7.3.6.10201";
-
-  src = fetchurl {
-    url = "https://dl.google.com/linux/earth/deb/pool/main/g/google-earth-pro-stable/google-earth-pro-stable_${version}-r0_${arch}.deb";
-    sha256 = "sha256-LqkXOSfE52+7x+Y0DBjYzvVKO0meytLNHuS/ia88FbI=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    makeWrapper
-    autoPatchelfHook
-    wrapQtAppsHook
-  ];
-  propagatedBuildInputs = [ xkeyboard-config ];
-  buildInputs = [
-    dbus
-    cups
-    fontconfig
-    freetype
-    glib
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
-    libGL
-    libGLU
-    libsm
-    libx11
-    libxcomposite
-    libxi
-    libxrender
-    libproxy
-    libxcb
-    libxml2_13
-    sqlite
-    zlib
-    alsa-lib
-  ];
-
-  doInstallCheck = true;
-
-  dontBuild = true;
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    # deb file contains a setuid binary, so 'dpkg -x' doesn't work here
-    mkdir deb
-    dpkg --fsys-tarfile $src | tar --extract -C deb
-
-    runHook postUnpack
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    mv deb/usr/* $out/
-    rmdir deb/usr
-    mv deb/* $out/
-    rm $out/bin/google-earth-pro $out/opt/google/earth/pro/googleearth
-
-    # patch and link googleearth binary
-    ln -s $out/opt/google/earth/pro/googleearth-bin $out/bin/googleearth-pro
-
-    # patch and link gpsbabel binary
-    ln -s $out/opt/google/earth/pro/gpsbabel $out/bin/gpsbabel
-
-    # Add desktop config file and icons
-    mkdir -p $out/share/{applications,icons/hicolor/{16x16,22x22,24x24,32x32,48x48,64x64,128x128,256x256}/apps,pixmaps}
-    ln -s $out/opt/google/earth/pro/google-earth-pro.desktop $out/share/applications/google-earth-pro.desktop
-    sed -i -e "s|Exec=.*|Exec=$out/bin/googleearth-pro|g" $out/opt/google/earth/pro/google-earth-pro.desktop
-    for size in 16 22 24 32 48 64 128 256; do
-      ln -s $out/opt/google/earth/pro/product_logo_"$size".png $out/share/icons/hicolor/"$size"x"$size"/apps/google-earth-pro.png
-    done
-    ln -s $out/opt/google/earth/pro/product_logo_256.png $out/share/pixmaps/google-earth-pro.png
-
-    runHook postInstall
-  '';
-
-  installCheckPhase = ''
-    $out/bin/gpsbabel -V > /dev/null
-  '';
-
-  # wayland is not supported by Qt included in binary package, so make sure it uses xcb
-  postFixup = ''
-    wrapProgram $out/bin/googleearth-pro \
-      --set QT_QPA_PLATFORM xcb \
-      --set QT_XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb"
-  '';
-
-  meta = {
-    description = "World sphere viewer";
-    homepage = "https://www.google.com/earth/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      xddxdd
-    ];
-    platforms = lib.platforms.linux;
-    knownVulnerabilities = [
-      "Includes vulnerable versions of bundled libraries: openssl, ffmpeg, gdal, and proj."
-    ];
-  };
-}
diff --git a/pkgs/by-name/go/googleearth-pro/package.nix b/pkgs/by-name/go/googleearth-pro/package.nix
new file mode 100644
index 000000000000..76722bdeb2e8
--- /dev/null
+++ b/pkgs/by-name/go/googleearth-pro/package.nix
@@ -0,0 +1,145 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  freetype,
+  glib,
+  libGL,
+  libGLU,
+  libsm,
+
+  libxcomposite,
+  libxi,
+  libxrender,
+  libx11,
+
+  libxcb,
+  sqlite,
+  zlib,
+  fontconfig,
+  dpkg,
+  libproxy,
+  libxml2_13,
+  gst_all_1,
+  dbus,
+  makeWrapper,
+
+  cups,
+  alsa-lib,
+
+  xkeyboard-config,
+  autoPatchelfHook,
+  wrapQtAppsHook,
+}:
+let
+  arch =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      "amd64"
+    else
+      throw "Unsupported system ${stdenv.hostPlatform.system} ";
+in
+stdenv.mkDerivation rec {
+  pname = "googleearth-pro";
+  version = "7.3.6.10201";
+
+  src = fetchurl {
+    url = "https://dl.google.com/linux/earth/deb/pool/main/g/google-earth-pro-stable/google-earth-pro-stable_${version}-r0_${arch}.deb";
+    sha256 = "sha256-LqkXOSfE52+7x+Y0DBjYzvVKO0meytLNHuS/ia88FbI=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    autoPatchelfHook
+    wrapQtAppsHook
+  ];
+  propagatedBuildInputs = [ xkeyboard-config ];
+  buildInputs = [
+    dbus
+    cups
+    fontconfig
+    freetype
+    glib
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+    libGL
+    libGLU
+    libsm
+    libx11
+    libxcomposite
+    libxi
+    libxrender
+    libproxy
+    libxcb
+    libxml2_13
+    sqlite
+    zlib
+    alsa-lib
+  ];
+
+  doInstallCheck = true;
+
+  dontBuild = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    # deb file contains a setuid binary, so 'dpkg -x' doesn't work here
+    mkdir deb
+    dpkg --fsys-tarfile $src | tar --extract -C deb
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    mv deb/usr/* $out/
+    rmdir deb/usr
+    mv deb/* $out/
+    rm $out/bin/google-earth-pro $out/opt/google/earth/pro/googleearth
+
+    # patch and link googleearth binary
+    ln -s $out/opt/google/earth/pro/googleearth-bin $out/bin/googleearth-pro
+
+    # patch and link gpsbabel binary
+    ln -s $out/opt/google/earth/pro/gpsbabel $out/bin/gpsbabel
+
+    # Add desktop config file and icons
+    mkdir -p $out/share/{applications,icons/hicolor/{16x16,22x22,24x24,32x32,48x48,64x64,128x128,256x256}/apps,pixmaps}
+    ln -s $out/opt/google/earth/pro/google-earth-pro.desktop $out/share/applications/google-earth-pro.desktop
+    sed -i -e "s|Exec=.*|Exec=$out/bin/googleearth-pro|g" $out/opt/google/earth/pro/google-earth-pro.desktop
+    for size in 16 22 24 32 48 64 128 256; do
+      ln -s $out/opt/google/earth/pro/product_logo_"$size".png $out/share/icons/hicolor/"$size"x"$size"/apps/google-earth-pro.png
+    done
+    ln -s $out/opt/google/earth/pro/product_logo_256.png $out/share/pixmaps/google-earth-pro.png
+
+    runHook postInstall
+  '';
+
+  installCheckPhase = ''
+    $out/bin/gpsbabel -V > /dev/null
+  '';
+
+  # wayland is not supported by Qt included in binary package, so make sure it uses xcb
+  postFixup = ''
+    wrapProgram $out/bin/googleearth-pro \
+      --set QT_QPA_PLATFORM xcb \
+      --set QT_XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb"
+  '';
+
+  meta = {
+    description = "World sphere viewer";
+    homepage = "https://www.google.com/earth/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      xddxdd
+    ];
+    platforms = lib.platforms.linux;
+    knownVulnerabilities = [
+      "Includes vulnerable versions of bundled libraries: openssl, ffmpeg, gdal, and proj."
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3eab3344b026..4d29198a9a87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9892,8 +9892,6 @@ with pkgs;
 
   q4wine = kdePackages.callPackage ../applications/misc/q4wine { };
 
-  googleearth-pro = libsForQt5.callPackage ../applications/misc/googleearth-pro { };
-
   gpsbabel-gui = gpsbabel.override {
     withGUI = true;
     withDoc = true;
