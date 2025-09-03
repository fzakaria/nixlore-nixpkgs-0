From: "Vunny Sodhi" <vunny.sodhi@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opera: init at 121.0.5600.50
Date: Wed, 03 Sep 2025 08:58:32 +0000
Message-ID: <439788.patch.513c4f61b0db@nixpkgs.nixlore.dev>
In-Reply-To: <439788@nixpkgs.nixlore.dev>
References: <439788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439788/commits/513c4f61b0db19a676150dcbf3fc1da874c9440c
X-GitHub-Login: vunnyso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for the Opera browser has been added.

Signed-off-by: Vunny Sodhi <vunny.sodhi@outlook.com>
---
 pkgs/by-name/op/opera/package.nix | 145 ++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix        |   1 -
 2 files changed, 145 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/op/opera/package.nix

diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
new file mode 100644
index 000000000000..b790f7b36e16
--- /dev/null
+++ b/pkgs/by-name/op/opera/package.nix
@@ -0,0 +1,145 @@
+{
+  alsa-lib,
+  atk,
+  cairo,
+  cups,
+  curl,
+  dbus,
+  dpkg,
+  expat,
+  fetchurl,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  gtk4,
+  lib,
+  libX11,
+  libxcb,
+  libXScrnSaver,
+  libXcomposite,
+  libXcursor,
+  libXdamage,
+  libXext,
+  libXfixes,
+  libXi,
+  libXrandr,
+  libXrender,
+  libXtst,
+  libdrm,
+  libnotify,
+  libpulseaudio,
+  libuuid,
+  libxshmfence,
+  libgbm,
+  nspr,
+  nss,
+  pango,
+  stdenv,
+  systemd,
+  at-spi2-atk,
+  at-spi2-core,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  qt6,
+  proprietaryCodecs ? false,
+  vivaldi-ffmpeg-codecs,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opera";
+  version = "121.0.5600.50";
+
+  src = fetchurl {
+    url = "${"https://get.geo.opera.com/pub/opera/desktop"}/${finalAttrs.version}/linux/opera-stable_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-mUSUVWEdcSrwbWY8XFFAHrS7nagcXnNoLOqS8oL09Cc=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    wrapGAppsHook3
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    curl
+    dbus
+    expat
+    fontconfig.lib
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    libX11
+    libXScrnSaver
+    libXcomposite
+    libXcursor
+    libXdamage
+    libXext
+    libXfixes
+    libXi
+    libXrandr
+    libXrender
+    libXtst
+    libdrm
+    libnotify
+    libuuid
+    libxcb
+    libxshmfence
+    libgbm
+    nspr
+    nss
+    pango
+    (lib.getLib stdenv.cc.cc)
+    qt6.qtbase
+  ];
+
+  runtimeDependencies = [
+    # Works fine without this except there is no sound.
+    libpulseaudio.out
+
+    # This is a little tricky. Without it the app starts then crashes. Then it
+    # brings up the crash report, which also crashes. `strace -f` hints at a
+    # missing libudev.so.0.
+    (lib.getLib systemd)
+
+    # Error at startup:
+    # "Illegal instruction (core dumped)"
+    gtk3
+    gtk4
+  ]
+  ++ lib.optionals proprietaryCodecs [ vivaldi-ffmpeg-codecs ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp -r usr $out
+    cp -r usr/share $out/share
+    # we already using QT6, autopatchelf wants to patch this as well
+    rm $out/usr/lib/x86_64-linux-gnu/opera/libqt5_shim.so
+    ln -s $out/usr/bin/opera $out/bin/opera
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.opera.com";
+    description = "Faster, safer and smarter web browser";
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ vunnyso ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 159f12b66d78..37e18e61f1d0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1800,7 +1800,6 @@ mapAliases {
   open-timeline-io = lib.warnOnInstantiate "'open-timeline-io' has been renamed to 'opentimelineio'" opentimelineio; # Added 2025-08-10
   opentofu-ls = lib.warnOnInstantiate "'opentofu-ls' has been renamed to 'tofu-ls'" tofu-ls; # Added 2025-06-10
   openvdb_11 = throw "'openvdb_11' has been removed in favor of the latest version'"; # Added 2025-05-03
-  opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
   orchis = throw "'orchis' has been renamed to/replaced by 'orchis-theme'"; # Converted to throw 2024-10-17
   omping = throw "'omping' has been removed because its upstream has been archived"; # Added 2025-05-10
   onlyoffice-bin = onlyoffice-desktopeditors; # Added 2024-09-20
