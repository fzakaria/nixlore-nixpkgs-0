From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] polymath: init at 1.4.5.8
Date: Sun, 14 Jun 2026 11:45:59 +0000
Message-ID: <531631.patch.b60e04723ffa@nixpkgs.nixlore.dev>
In-Reply-To: <531631@nixpkgs.nixlore.dev>
References: <531631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531631/commits/b60e04723ffae65a27c93528edf57c01f49cea9b
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Brandon Talbot <bjtal91@gmail.com>
Co-authored-by: Michaili K <git@michaili.dev>
---
 pkgs/by-name/po/polymath/package.nix | 126 +++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/po/polymath/package.nix

diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
new file mode 100644
index 000000000000..672d38e90e2a
--- /dev/null
+++ b/pkgs/by-name/po/polymath/package.nix
@@ -0,0 +1,126 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  dpkg,
+  autoPatchelfHook,
+  makeWrapper,
+
+  atk,
+  coreutils,
+  glib,
+  gnugrep,
+  xprop,
+  libayatana-appindicator,
+  libsecret,
+  libusb1,
+  libkrb5,
+  runtimeShell,
+  curl,
+  dbus,
+  librsvg,
+  libbsd,
+  libxv,
+  libxml2_13,
+  libva,
+  gnutls,
+  libvdpau,
+  alsa-lib,
+  pulseaudio,
+  mesa,
+  libxscrnsaver,
+  libxpresent,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pname = "polymath";
+  version = "1.4.5.8";
+
+  src = fetchurl {
+    url = "https://fluxkeyboard.com/updates/polymath/linux/deb/polymath_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-gp4wxzNUIl5pnY8LcJp2Tl3ZXoQk7PfVXk1Ctu3G2wg=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    autoPatchelfHook
+  ];
+  buildInputs = [
+    atk
+    glib
+    libayatana-appindicator
+    libsecret
+    libusb1
+    libkrb5
+    librsvg
+    libbsd
+    libxv
+    libxml2_13
+    libva
+    gnutls
+    libvdpau
+    alsa-lib
+    pulseaudio
+    mesa
+    libxscrnsaver
+    libxpresent
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    mv usr/* $out/
+    rmdir usr
+    mv ./* $out/
+
+    for script in $out/opt/polymath/waylandMonitors/*/*.sh; do
+      substituteInPlace "$script" \
+        --replace-fail "#!/bin/bash" "#!${runtimeShell}"
+    done
+
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    mv $out/share/pixmaps/polymath.png $out/share/icons/hicolor/512x512/apps/
+    rmdir $out/share/pixmaps
+
+    makeWrapper $out/opt/polymath/polymath $out/bin/polymath \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            gnugrep
+            xprop
+            curl
+            dbus
+            libsecret
+          ]
+        } \
+        --prefix LD_LIBRARY_PATH : $out/opt/polymath/lib
+
+    substituteInPlace $out/share/applications/com.fluxkeyboard.polymath.desktop \
+      --replace-fail "Exec=/opt/polymath/polymath" "Exec=polymath" \
+      --replace-fail "Icon=/usr/share/pixmaps/polymath.png" "Icon=polymath"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Flux Keyboard Software";
+    longDescription = "Software to configure and control the Flux Keyboard";
+    homepage = "https://fluxkeyboard.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    mainProgram = "polymath";
+    maintainers = with lib.maintainers; [
+      darkjaguar91
+      michailik
+      BatteredBunny
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
