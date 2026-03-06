From: "twoneis" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osmium: init at 0.0.16
Date: Fri, 06 Mar 2026 12:27:18 +0000
Message-ID: <497201.patch.e746eabfd16d@nixpkgs.nixlore.dev>
In-Reply-To: <497201@nixpkgs.nixlore.dev>
References: <497201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497201/commits/e746eabfd16d4915b120f381f24a9ef09fb79932
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 108 +++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/os/osmium/package.nix

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
new file mode 100644
index 000000000000..f3b7376034be
--- /dev/null
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -0,0 +1,108 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  makeDesktopItem,
+  makeShellWrapper,
+  autoPatchelfHook,
+  libgcc,
+  libx11,
+  libxext,
+  libxcb,
+  libGL,
+  ffmpeg,
+  glib,
+  dbus,
+  pango,
+  libxcomposite,
+  libxdamage,
+  libxrandr,
+  libxkbcommon,
+  libgbm,
+  nss,
+  nspr,
+  gtk3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "osmium";
+  version = "0.0.16";
+
+  src = fetchurl {
+    url = "https://updater.osmium.chat/Osmium-${version}-alpha-x64.tar.gz";
+    hash = "sha256-dMOyZ9oPVnLt6MHeQwsMJ03wgvaKzalynwAL/PRfI28=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeShellWrapper
+  ];
+
+  buildInputs = [
+    libgcc
+    libx11
+    libxext
+    libxcb
+    ffmpeg
+    glib
+    dbus
+    pango
+    libxcomposite
+    libxdamage
+    libxrandr
+    libxkbcommon
+    libgbm
+    nss
+    nspr
+    gtk3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,opt,share/{pixmaps,icons/hicolor/256x256/apps}}
+
+    mv * $out/opt/
+    chmod +x $out/opt/osmium
+
+    ln -s $out/opt/osmium $out/bin/
+
+    wrapProgramShell $out/opt/osmium \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]}
+
+    ln -s $out/opt/resources/assets/icons/256x256.png $out/share/pixmaps/osmium.png
+    ln -s $out/opt/resources/assets/icons/256x256.png $out/share/icons/hicolor/256x256/apps/osmium.png
+
+    runHook postInstall
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "osmium";
+    exec = "osmium";
+    icon = "osmium";
+    desktopName = "Osmium";
+    genericName = "A globally distributed community messaging and voice/video platform.";
+    categories = [
+      "Network"
+      "InstantMessaging"
+    ];
+    mimeTypes = [ "x-scheme-handler/osmium" ];
+    startupWMClass = "Osmium";
+  };
+
+  meta = {
+    description = "Globally distributed community messaging and voice/video platform";
+    homepage = "https://osmium.chat/";
+    license = lib.licenses.unfree;
+    mainProgram = "osmium";
+    maintainers = with lib.maintainers; [
+      twoneis
+    ];
+    platforms = [
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
