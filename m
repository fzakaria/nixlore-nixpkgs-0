From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordpass: remove
Date: Sun, 20 Sep 2026 04:04:43 +0000
Message-ID: <565126.patch.65fe6e3a0308@nixpkgs.nixlore.dev>
In-Reply-To: <565126@nixpkgs.nixlore.dev>
References: <565126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565126/commits/65fe6e3a030810326050742fd4cd6f56a86111d5
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nordpass/package.nix | 176 ---------------------------
 pkgs/top-level/aliases.nix           |   1 +
 2 files changed, 1 insertion(+), 176 deletions(-)
 delete mode 100644 pkgs/by-name/no/nordpass/package.nix

diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
deleted file mode 100644
index 27bc82024cae..000000000000
--- a/pkgs/by-name/no/nordpass/package.nix
+++ /dev/null
@@ -1,176 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  squashfs-tools,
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
-  libsm,
-  libice,
-  libxshmfence,
-  libxcb,
-  alsa-lib,
-  freetype,
-  glib,
-  pango,
-  cairo,
-  atk,
-  gdk-pixbuf,
-  gtk3,
-  cups,
-  nspr,
-  nss_latest,
-  libpng,
-  libnotify,
-  libgcrypt,
-  systemd,
-  fontconfig,
-  dbus,
-  expat,
-  curlWithGnuTls,
-  zlib,
-  at-spi2-atk,
-  at-spi2-core,
-  libdrm,
-  libgbm,
-  libxkbcommon,
-  harfbuzz,
-  libsecret,
-  buildFHSEnv,
-}:
-
-let
-  # determine these versions from
-  # curl -H 'Snap-Device-Series: 16' http://api.snapcraft.io/v2/snaps/info/nordpass
-  version = "7.6.18";
-  snapVersion = "221";
-  snapId = "00CQ2MvSr0Ex7zwdGhCYTa0ZLMw3H6hf";
-  snapBaseUrl = "https://api.snapcraft.io/api/v1/snaps/download/";
-
-  deps = [
-    alsa-lib
-    at-spi2-atk
-    at-spi2-core
-    atk
-    cairo
-    cups
-    curlWithGnuTls
-    dbus
-    expat
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    gtk3
-    harfbuzz
-    libdrm
-    libgcrypt
-    libnotify
-    libpng
-    libsecret
-    libxkbcommon
-    libgbm
-    nspr
-    nss_latest
-    pango
-    stdenv.cc.cc
-    systemd
-    libice
-    libsm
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
-    libxshmfence
-    libxtst
-    zlib
-  ];
-
-  thisPackage = stdenv.mkDerivation {
-    pname = "nordpass";
-
-    inherit version;
-
-    src = fetchurl {
-      url = "${snapBaseUrl}${snapId}_${snapVersion}.snap";
-      hash = "sha256-KIFdUwyojAYTAaBXyLAgsHxMIAfS2rK4b2xtuJjwH8A=";
-    };
-
-    nativeBuildInputs = [ squashfs-tools ];
-
-    dontStrip = true;
-    dontPatchELF = true;
-
-    unpackPhase = ''
-      runHook preUnpack
-      unsquashfs "$src"
-      cd squashfs-root
-      runHook postUnpack
-    '';
-
-    # Prevent double wrapping
-    dontWrapGApps = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p "$out/opt/nordpass"
-      cp -r . "$out/opt/nordpass/"
-
-      mkdir -p $out/bin
-      ln -s "$out/opt/nordpass/nordpass" "$out/bin/nordpass"
-
-      # Desktop file
-      mkdir -p "$out/share/applications/"
-      cp "$out/opt/nordpass/meta/gui/nordpass.desktop" "$out/share/applications/"
-      # Icon
-      mkdir -p "$out/share/icons/hicolor/512x512/apps"
-      cp "$out/opt/nordpass/meta/gui/icon.png" \
-        "$out/share/icons/hicolor/512x512/apps/nordpass.png"
-
-      sed -i -e "s#^Icon=.*\$#Icon=$out/share/icons/hicolor/512x512/apps/nordpass.png#" \
-        "$out/share/applications/nordpass.desktop"
-
-      runHook postInstall
-    '';
-
-    meta = {
-      homepage = "https://nordpass.com/";
-      description = "Secure and simple password manager for a stress-free online experience";
-      license = lib.licenses.unfree;
-      mainProgram = "nordpass";
-      maintainers = with lib.maintainers; [ coconnor ];
-      platforms = [ "x86_64-linux" ];
-      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    };
-  };
-in
-
-buildFHSEnv {
-  inherit (thisPackage) pname version;
-  targetPkgs = _: deps ++ [ thisPackage ];
-  runScript = "nordpass";
-
-  extraInstallCommands = ''
-    mkdir -p "$out/share"
-    cp -r ${thisPackage}/share/* "$out/share/"
-  '';
-
-  inherit (thisPackage) meta;
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9ca94a35b3c5..3f36fa1bb559 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1868,6 +1868,7 @@ mapAliases {
   nodePackages_latest = throw "nodePackages has been removed. Many packages are now available at the top level (e.g. `pkgs.package-name`). Check on https://search.nixos.org to see if the package is still available."; # Added 2026-03-03
   nofi = throw "'nofi' has been removed due to being archived upstream."; # Added 2026-01-16
   nomacs-qt6 = nomacs; # Added 2025-08-30
+  nordpass = throw "nordpass has been removed."; # Added 2026-09-19
   norouter = throw "norouter has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-29
   notary = throw "'notary' has been removed due to being archived upstream. Consider using 'notation' instead."; # Added 2025-11-13
   notepadqq = throw "'notepadqq' has been removed due to upstream stopping maintenance in 2023."; # Added 2026-02-10
