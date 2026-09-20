From: "cakeforcat" <julia@cakeforcat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jlcone: init at 1.0.73
Date: Sun, 20 Sep 2026 14:56:26 +0000
Message-ID: <565258.patch.c95a8a98872c@nixpkgs.nixlore.dev>
In-Reply-To: <565258@nixpkgs.nixlore.dev>
References: <565258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565258/commits/c95a8a98872c6b45e61ccdaccd7cb5dbd4acca37
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jl/jlcone/package.nix | 163 +++++++++++++++++++++++++++++
 1 file changed, 163 insertions(+)
 create mode 100644 pkgs/by-name/jl/jlcone/package.nix

diff --git a/pkgs/by-name/jl/jlcone/package.nix b/pkgs/by-name/jl/jlcone/package.nix
new file mode 100644
index 000000000000..f320dc82f624
--- /dev/null
+++ b/pkgs/by-name/jl/jlcone/package.nix
@@ -0,0 +1,163 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  makeWrapper,
+  wrapGAppsHook3,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  ffmpeg,
+  glib,
+  glibc,
+  gtk3,
+  libx11,
+  libdrm,
+  libnotify,
+  libsecret,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  systemd,
+  vulkan-loader,
+  libglvnd,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jlcone";
+  version = "1.0.73";
+
+  src = fetchurl {
+    url = "https://rs.jlcone.com/static/APP/app_version/jlcone-${finalAttrs.version}.deb";
+    sha256 = "sha256-Nf4nim48jegVERfsVFLMLB3NR0DlK/IsujPPSPrmVF4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeWrapper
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
+    ffmpeg
+    glib
+    glibc
+    gtk3
+    libdrm
+    libnotify
+    libsecret
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    mesa
+    nspr
+    nss
+    pango
+    systemd
+    libx11
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libxcb
+  ];
+
+  unpackPhase = ''
+    ar -x $src
+    tar -xf data.tar.xz
+  '';
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libQt5Core.so.5"
+    "libQt5Gui.so.5"
+    "libQt5Widgets.so.5"
+    "libQt6Core.so.6"
+    "libQt6Gui.so.6"
+    "libQt6Widgets.so.6"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r usr/* $out/ 2>/dev/null || true
+    cp -r opt/* $out/ 2>/dev/null || true
+    cp -r bin/* $out/ 2>/dev/null || true
+
+    substituteInPlace $out/share/applications/jlcone.desktop \
+      --replace-fail "/opt/JLCONE" "$out/bin"
+
+    MAIN_BIN=$(find $out -type f -executable -size +10M | head -n1)
+
+    if [ -n "$MAIN_BIN" ]; then
+      mkdir -p $out/bin
+      ln -sf "$MAIN_BIN" "$out/bin/jlcone"
+
+      # We use lib.makeLibraryPath here
+      wrapProgram "$out/bin/jlcone" \
+        --prefix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+            libglvnd
+            mesa
+            libdrm
+            vulkan-loader
+            libxkbcommon
+            gtk3
+            alsa-lib
+            nss
+            nspr
+            expat
+            dbus
+            at-spi2-core
+            pango
+            cairo
+            libsecret
+            libnotify
+            systemd
+          ]
+        }" \
+        --add-flags "--no-sandbox"
+    fi
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "JLCONE - JLCPCB Desktop Client";
+    platforms = [ "x86_64-linux" ];
+    homepage = "https://jlcone.com/download";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ cakeforcat ];
+    mainProgram = "JLCONE";
+  };
+})
