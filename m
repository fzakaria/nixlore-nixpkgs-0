From: "Nicole" <frega.nicole@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anycubic-slicer-next: init at 1.3.7171
Date: Wed, 25 Feb 2026 15:20:54 +0000
Message-ID: <494066.patch.c46bdf62c21c@nixpkgs.nixlore.dev>
In-Reply-To: <494066@nixpkgs.nixlore.dev>
References: <494066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494066/commits/c46bdf62c21c664f9f4081460e814af67105c81a
X-GitHub-Login: myNicole98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/anycubic-slicer-next/package.nix       | 260 ++++++++++++++++++
 1 file changed, 260 insertions(+)
 create mode 100644 pkgs/by-name/an/anycubic-slicer-next/package.nix

diff --git a/pkgs/by-name/an/anycubic-slicer-next/package.nix b/pkgs/by-name/an/anycubic-slicer-next/package.nix
new file mode 100644
index 000000000000..0b03649cbfd6
--- /dev/null
+++ b/pkgs/by-name/an/anycubic-slicer-next/package.nix
@@ -0,0 +1,260 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  buildFHSEnv,
+  writeShellScript,
+  gtk3,
+  glib,
+  libGL,
+  mesa,
+  cairo,
+  pango,
+  gdk-pixbuf,
+  atk,
+  dbus,
+  libx11,
+  libxext,
+  libxrender,
+  libxtst,
+  libxi,
+  libxfixes,
+  libxcb,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxrandr,
+  libxscrnsaver,
+  alsa-lib,
+  udev,
+  nspr,
+  nss,
+  expat,
+  cups,
+  at-spi2-atk,
+  at-spi2-core,
+  libdrm,
+  wayland,
+  libxkbcommon,
+  webkitgtk_4_1,
+  openssl,
+  zlib,
+  libpng,
+  libjpeg,
+  freetype,
+  fontconfig,
+  sqlite,
+  curl,
+  vulkan-loader,
+}:
+
+let
+  unwrapped = stdenv.mkDerivation (finalAttrs: {
+    pname = "anycubic-slicer-next-unwrapped";
+    version = "1.3.7171";
+
+    src = fetchurl {
+      url = "https://cdn-universe-slicer.anycubic.com/prod/dists/noble/main/binary-amd64/AnycubicSlicerNext-${finalAttrs.version}_20250928_162543-Ubuntu_24_04_2_LTS.deb";
+      hash = "sha256-oB/oY8xO/o+UOXR4K/yy0dAIrjB3ztBl9j24k9ceH5I=";
+    };
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      dpkg
+    ];
+
+    buildInputs = [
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
+    ];
+
+    dontBuild = true;
+
+    unpackPhase = ''
+      dpkg-deb -x $src unpacked
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm755 unpacked/usr/bin/AnycubicSlicerNext $out/lib/anycubic-slicer-next/AnycubicSlicerNext
+
+      find unpacked -name '*.so' -o -name '*.so.*' | while read -r f; do
+        install -Dm755 "$f" $out/lib/anycubic-slicer-next/$(basename "$f")
+      done
+
+      mkdir -p $out/share
+      cp -r unpacked/usr/share/AnycubicSlicerNext $out/share/AnycubicSlicerNext
+
+      # Extract icon - just take the first png/svg found (avoids case statement issues)
+      iconFile=$(find unpacked -type f \( -name "*.png" -o -name "*.svg" \) -print -quit 2>/dev/null)
+      if [ -n "$iconFile" ]; then
+        mkdir -p $out/share/icons/hicolor/256x256/apps
+        cp "$iconFile" $out/share/icons/hicolor/256x256/apps/anycubic-slicer-next.png
+      fi
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "G-code slicer for Anycubic 3D printers (unwrapped binary)";
+      homepage = "https://wiki.anycubic.com/en/software-and-app/anycubic-slicer-next-linux";
+      license = lib.licenses.unfree;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      platforms = [ "x86_64-linux" ];
+      maintainers = [ ];
+    };
+  });
+
+  runtimeLibs = [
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
+  ];
+
+  launcherScript = writeShellScript "anycubic-slicer-next-launcher" ''
+    if [ -d /run/opengl-driver/lib ]; then
+      export LD_LIBRARY_PATH=/run/opengl-driver/lib:$LD_LIBRARY_PATH
+    fi
+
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
+    fi
+
+    exec /lib/anycubic-slicer-next/AnycubicSlicerNext "$@"
+  '';
+
+in
+buildFHSEnv {
+  name = "anycubic-slicer-next";
+
+  targetPkgs = _: runtimeLibs ++ [ unwrapped ];
+
+  extraBwrapArgs = [
+    "--ro-bind"
+    "${unwrapped}/share/AnycubicSlicerNext"
+    "/usr/share/AnycubicSlicerNext"
+  ];
+
+  runScript = "${launcherScript}";
+
+  extraInstallCommands = ''
+        mkdir -p $out/share/applications $out/share/icons/hicolor/256x256/apps
+
+        if [ -f ${unwrapped}/share/icons/hicolor/256x256/apps/anycubic-slicer-next.png ]; then
+          cp ${unwrapped}/share/icons/hicolor/256x256/apps/anycubic-slicer-next.png \
+            $out/share/icons/hicolor/256x256/apps/
+        fi
+
+        cat > $out/share/applications/anycubic-slicer-next.desktop << EOF
+    [Desktop Entry]
+    Name=Anycubic Slicer Next
+    Comment=G-code slicer for Anycubic 3D printers
+    Exec=$out/bin/anycubic-slicer-next
+    Icon=anycubic-slicer-next
+    Terminal=false
+    Type=Application
+    Categories=Graphics;3DGraphics;Engineering;
+    StartupNotify=true
+    EOF
+  '';
+
+  meta = {
+    description = "G-code slicer for Anycubic 3D printers, based on OrcaSlicer";
+    homepage = "https://wiki.anycubic.com/en/software-and-app/anycubic-slicer-next-linux";
+    changelog = "https://wiki.anycubic.com/en/software-and-app/anycubic-slicer-next-linux";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "anycubic-slicer-next";
+    maintainers = [ ];
+  };
+}
