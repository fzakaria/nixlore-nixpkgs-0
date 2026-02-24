From: "Nicole" <74139268+myNicole98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update Anycubic Slicer Next package configuration
Date: Tue, 24 Feb 2026 11:22:09 +0000
Message-ID: <493630.patch.0443519b835a@nixpkgs.nixlore.dev>
In-Reply-To: <493630@nixpkgs.nixlore.dev>
References: <493630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493630/commits/0443519b835a04f3129126c2781eef84b891627b
X-GitHub-Login: myNicole98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor Anycubic Slicer Next package
---
 .../an/anycubic-slicer-next/package.nix       | 209 +++++++++++++-----
 1 file changed, 149 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/an/anycubic-slicer-next/package.nix b/pkgs/by-name/an/anycubic-slicer-next/package.nix
index 7840b5f7b543..c92f837b50ec 100644
--- a/pkgs/by-name/an/anycubic-slicer-next/package.nix
+++ b/pkgs/by-name/an/anycubic-slicer-next/package.nix
@@ -8,7 +8,6 @@
   writeShellScript,
   gtk3,
   glib,
-  glibc,
   libGL,
   mesa,
   cairo,
@@ -16,18 +15,18 @@
   gdk-pixbuf,
   atk,
   dbus,
-  libX11,
-  libXext,
-  libXrender,
-  libXtst,
-  libXi,
-  libXfixes,
+  libx11,
+  libxext,
+  libxrender,
+  libxtst,
+  libxi,
+  libxfixes,
   libxcb,
-  libXcomposite,
-  libXcursor,
-  libXdamage,
-  libXrandr,
-  libXScrnSaver,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxrandr,
+  libxscrnsaver,
   alsa-lib,
   udev,
   nspr,
@@ -52,63 +51,145 @@
 }:
 
 let
-  unwrapped = stdenv.mkDerivation rec {
+  unwrapped = stdenv.mkDerivation (finalAttrs: {
     pname = "anycubic-slicer-next-unwrapped";
-    version = "1.3.7171-20250928";
+    version = "1.3.7171";
 
     src = fetchurl {
-      url = "https://cdn-universe-slicer.anycubic.com/prod/dists/noble/main/binary-amd64/AnycubicSlicerNext-1.3.7171_20250928_162543-Ubuntu_24_04_2_LTS.deb";
+      url = "https://cdn-universe-slicer.anycubic.com/prod/dists/noble/main/binary-amd64/AnycubicSlicerNext-${finalAttrs.version}_20250928_162543-Ubuntu_24_04_2_LTS.deb";
       hash = "sha256-oB/oY8xO/o+UOXR4K/yy0dAIrjB3ztBl9j24k9ceH5I=";
     };
 
-    nativeBuildInputs = [ autoPatchelfHook dpkg ];
+    nativeBuildInputs = [
+      autoPatchelfHook
+      dpkg
+    ];
 
     buildInputs = [
-      gtk3 glib glibc libGL mesa cairo pango gdk-pixbuf atk dbus
-      libX11 libXext libXrender libXtst libXi libXfixes libxcb
-      libXcomposite libXcursor libXdamage libXrandr libXScrnSaver
-      alsa-lib udev nspr nss expat cups at-spi2-atk at-spi2-core
-      libdrm wayland libxkbcommon webkitgtk_4_1 openssl zlib libpng
-      libjpeg freetype fontconfig sqlite curl
+      gtk3
+      glib
+      libGL
+      mesa
+      cairo
+      pango
+      gdk-pixbuf
+      atk
+      dbus
+      libx11
+      libxext
+      libxrender
+      libxtst
+      libxi
+      libxfixes
+      libxcb
+      libxcomposite
+      libxcursor
+      libxdamage
+      libxrandr
+      libxscrnsaver
+      alsa-lib
+      udev
+      nspr
+      nss
+      expat
+      cups
+      at-spi2-atk
+      at-spi2-core
+      libdrm
+      wayland
+      libxkbcommon
+      webkitgtk_4_1
+      openssl
+      zlib
+      libpng
+      libjpeg
+      freetype
+      fontconfig
+      sqlite
+      curl
     ];
 
-    autoPatchelfLibs = [ "lib/anycubic-slicer-next" ];
+    dontBuild = true;
 
-    unpackPhase = "dpkg-deb -x $src unpacked";
+    unpackPhase = ''
+      dpkg-deb -x $src unpacked
+    '';
 
     installPhase = ''
       runHook preInstall
 
-      install -Dm755 unpacked/usr/bin/AnycubicSlicerNext \
-        $out/lib/anycubic-slicer-next/AnycubicSlicerNext
+      install -Dm755 unpacked/usr/bin/AnycubicSlicerNext $out/lib/anycubic-slicer-next/AnycubicSlicerNext
 
-      find unpacked -name '*.so' -o -name '*.so.*' | while read f; do
+      find unpacked -name '*.so' -o -name '*.so.*' | while read -r f; do
         install -Dm755 "$f" $out/lib/anycubic-slicer-next/$(basename "$f")
       done
 
       mkdir -p $out/share
       cp -r unpacked/usr/share/AnycubicSlicerNext $out/share/AnycubicSlicerNext
 
-      find unpacked -name "*.png" -o -name "*.svg" | while read f; do
-        case "$(basename "$f")" in
-          *icon*|*logo*|*Anycubic*|*anycubic*)
-            mkdir -p $out/share/icons/hicolor/256x256/apps
-            cp "$f" $out/share/icons/hicolor/256x256/apps/anycubic-slicer-next.png
-            ;;
-        esac
-      done
+      # Extract icon - just take the first png/svg found (avoids case statement issues)
+      iconFile=$(find unpacked -type f \( -name "*.png" -o -name "*.svg" \) -print -quit 2>/dev/null)
+      if [ -n "$iconFile" ]; then
+        mkdir -p $out/share/icons/hicolor/256x256/apps
+        cp "$iconFile" $out/share/icons/hicolor/256x256/apps/anycubic-slicer-next.png
+      fi
 
       runHook postInstall
     '';
-  };
+
+    meta = {
+      description = "G-code slicer for Anycubic 3D printers (unwrapped binary)";
+      homepage = "https://wiki.anycubic.com/en/software-and-app/anycubic-slicer-next-linux";
+      license = lib.licenses.unfree;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      platforms = [ "x86_64-linux" ];
+      maintainers = with lib.maintainers; [ ];
+    };
+  });
 
   runtimeLibs = [
-    gtk3 glib glibc libGL mesa cairo pango gdk-pixbuf atk dbus
-    libX11 libXext libXrender libXtst libXi libXfixes libxcb
-    libXcomposite libXcursor libXdamage libXrandr libXScrnSaver
-    alsa-lib udev nspr nss expat cups at-spi2-atk at-spi2-core
-    libdrm wayland libxkbcommon webkitgtk_4_1 openssl zlib libpng
-    libjpeg freetype fontconfig sqlite curl vulkan-loader
+    gtk3
+    glib
+    libGL
+    mesa
+    cairo
+    pango
+    gdk-pixbuf
+    atk
+    dbus
+    libx11
+    libxext
+    libxrender
+    libxtst
+    libxi
+    libxfixes
+    libxcb
+    libxcomposite
+    libxcursor
+    libxdamage
+    libxrandr
+    libxscrnsaver
+    alsa-lib
+    udev
+    nspr
+    nss
+    expat
+    cups
+    at-spi2-atk
+    at-spi2-core
+    libdrm
+    wayland
+    libxkbcommon
+    webkitgtk_4_1
+    openssl
+    zlib
+    libpng
+    libjpeg
+    freetype
+    fontconfig
+    sqlite
+    curl
+    vulkan-loader
   ];
 
   launcherScript = writeShellScript "anycubic-slicer-next-launcher" ''
@@ -116,25 +197,30 @@ let
       export LD_LIBRARY_PATH=/run/opengl-driver/lib:$LD_LIBRARY_PATH
     fi
 
-    export __GLX_VENDOR_LIBRARY_NAME=mesa
-    export MESA_LOADER_DRIVER_OVERRIDE=zink
-    export GALLIUM_DRIVER=zink
-    export WEBKIT_DISABLE_DMABUF_RENDERER=1
-    
-    if [ -f /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json ]; then
-      export __EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json
+    # Workaround for blank 3D preview on NVIDIA + Wayland
+    # Uses Zink (OpenGL-on-Vulkan) to avoid NVIDIA's GBM/EGL issues
+    if [ "''${XDG_SESSION_TYPE:-}" = "wayland" ] && [ -f /run/opengl-driver/share/glvnd/egl_vendor.d/10_nvidia.json ]; then
+      export __GLX_VENDOR_LIBRARY_NAME=mesa
+      export MESA_LOADER_DRIVER_OVERRIDE=zink
+      export GALLIUM_DRIVER=zink
+      export WEBKIT_DISABLE_DMABUF_RENDERER=1
+      if [ -f /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json ]; then
+        export __EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json
+      fi
     fi
 
     exec /lib/anycubic-slicer-next/AnycubicSlicerNext "$@"
   '';
 
 in buildFHSEnv {
-  name = "AnycubicSlicerNext";
+  name = "anycubic-slicer-next";
 
   targetPkgs = _: runtimeLibs ++ [ unwrapped ];
 
   extraBwrapArgs = [
-    "--ro-bind" "${unwrapped}/share/AnycubicSlicerNext" "/usr/share/AnycubicSlicerNext"
+    "--ro-bind"
+    "${unwrapped}/share/AnycubicSlicerNext"
+    "/usr/share/AnycubicSlicerNext"
   ];
 
   runScript = "${launcherScript}";
@@ -142,14 +228,16 @@ in buildFHSEnv {
   extraInstallCommands = ''
     mkdir -p $out/share/applications $out/share/icons/hicolor/256x256/apps
 
-    cp ${unwrapped}/share/icons/hicolor/256x256/apps/anycubic-slicer-next.png \
-       $out/share/icons/hicolor/256x256/apps/
+    if [ -f ${unwrapped}/share/icons/hicolor/256x256/apps/anycubic-slicer-next.png ]; then
+      cp ${unwrapped}/share/icons/hicolor/256x256/apps/anycubic-slicer-next.png \
+        $out/share/icons/hicolor/256x256/apps/
+    fi
 
-    cat > $out/share/applications/AnycubicSlicerNext.desktop << EOF
+    cat > $out/share/applications/anycubic-slicer-next.desktop << EOF
 [Desktop Entry]
 Name=Anycubic Slicer Next
 Comment=G-code slicer for Anycubic 3D printers
-Exec=$out/bin/AnycubicSlicerNext
+Exec=$out/bin/anycubic-slicer-next
 Icon=anycubic-slicer-next
 Terminal=false
 Type=Application
@@ -158,13 +246,14 @@ StartupNotify=true
 EOF
   '';
 
-  meta = with lib; {
+  meta = {
     description = "G-code slicer for Anycubic 3D printers, based on OrcaSlicer";
     homepage = "https://wiki.anycubic.com/en/software-and-app/anycubic-slicer-next-linux";
-    license = licenses.agpl3Only;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    changelog = "https://wiki.anycubic.com/en/software-and-app/anycubic-slicer-next-linux";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [ "x86_64-linux" ];
-    mainProgram = "AnycubicSlicerNext";
-    maintainers = [ ];
+    mainProgram = "anycubic-slicer-next";
+    maintainers = with lib.maintainers; [ ];
   };
 }
