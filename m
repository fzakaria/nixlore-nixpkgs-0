From: "Paul Mika Rohde" <git@paulmiro.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avocode: remove
Date: Wed, 27 May 2026 20:31:22 +0000
Message-ID: <524998.patch.8d8838c42762@nixpkgs.nixlore.dev>
In-Reply-To: <524998@nixpkgs.nixlore.dev>
References: <524998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524998/commits/8d8838c42762fbd282df8faeb1b6d1f846ccad1d
X-GitHub-Login: paulmiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avocode/package.nix | 155 ----------------------------
 pkgs/top-level/aliases.nix          |   1 +
 2 files changed, 1 insertion(+), 155 deletions(-)
 delete mode 100644 pkgs/by-name/av/avocode/package.nix

diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
deleted file mode 100644
index 6845d24ac124..000000000000
--- a/pkgs/by-name/av/avocode/package.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeDesktopItem,
-  fetchurl,
-  unzip,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  atk,
-  at-spi2-atk,
-  pango,
-  cairo,
-  freetype,
-  fontconfig,
-  dbus,
-  nss,
-  nspr,
-  alsa-lib,
-  cups,
-  expat,
-  udev,
-  adwaita-icon-theme,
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
-  libxshmfence,
-  libxcb,
-  mozjpeg,
-  makeWrapper,
-  wrapGAppsHook3,
-  libuuid,
-  at-spi2-core,
-  libdrm,
-  libgbm,
-  libxkbcommon,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "avocode";
-  version = "4.15.6";
-
-  src = fetchurl {
-    url = "https://media.avocode.com/download/avocode-app/${version}/avocode-${version}-linux.zip";
-    sha256 = "sha256-vNQT4jyMIIAk1pV3Hrp40nawFutWCv7xtwg2gU6ejy0=";
-  };
-
-  libPath = lib.makeLibraryPath [
-    stdenv.cc.cc
-    at-spi2-core.out
-    gdk-pixbuf
-    glib
-    gtk3
-    atk
-    at-spi2-atk
-    pango
-    cairo
-    freetype
-    fontconfig
-    dbus
-    nss
-    nspr
-    alsa-lib
-    cups
-    expat
-    udev
-    libx11
-    libxcb
-    libxshmfence
-    libxkbcommon
-    libxi
-    libxcursor
-    libxdamage
-    libxrandr
-    libxcomposite
-    libxext
-    libxfixes
-    libxrender
-    libxtst
-    libxscrnsaver
-    libuuid
-    libdrm
-    libgbm
-  ];
-
-  desktopItem = makeDesktopItem {
-    name = "Avocode";
-    exec = "avocode";
-    icon = "avocode";
-    desktopName = "Avocode";
-    genericName = "Design Inspector";
-    categories = [ "Development" ];
-    comment = "The bridge between designers and developers";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    wrapGAppsHook3
-    unzip
-  ];
-  buildInputs = [
-    gtk3
-    adwaita-icon-theme
-  ];
-
-  # src is producing multiple folder on unzip so we must
-  # override unpackCmd to extract it into newly created folder
-  unpackCmd = ''
-    mkdir out
-    unzip $curSrc -d out
-  '';
-
-  installPhase = ''
-    substituteInPlace avocode.desktop.in \
-      --replace /path/to/avocode-dir/Avocode $out/bin/avocode \
-      --replace /path/to/avocode-dir/avocode.png avocode
-
-    mkdir -p share/applications share/pixmaps
-    mv avocode.desktop.in share/applications/avocode.desktop
-    mv avocode.png share/pixmaps/
-
-    rm resources/cjpeg
-    cp -av . $out
-
-    mkdir $out/bin
-    ln -s $out/avocode $out/bin/avocode
-    ln -s ${mozjpeg}/bin/cjpeg $out/resources/cjpeg
-  '';
-
-  postFixup = ''
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/avocode
-    for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
-      patchelf --set-rpath ${libPath}:$out/ $file || true
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://avocode.com/";
-    description = "Bridge between designers and developers";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ megheaiulian ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index aadc6a1d69f3..dd0b30164eb5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -347,6 +347,7 @@ mapAliases {
   autoreconfHook264 = throw "'autoreconfHook264' has been removed in favor of 'autoreconfHook'"; # Added 2025-07-21
   autoreconfHook271 = throw "'autoreconfHook271' has been removed in favor of 'autoreconfHook'"; # Added 2026-03-29
   av-98 = throw "'av-98' has been removed because it has been broken since at least November 2024."; # Added 2025-10-03
+  avocode = throw "'avocode' has been removed as it was sunset in October 2023"; # Added 2026-05-27
   avr-sim = throw "'avr-sim' has been removed as it was broken and unmaintained. Possible alternatives are 'simavr', SimulAVR and AVRStudio."; # Added 2025-05-31
   awesome-4-0 = throw "'awesome-4-0' has been renamed to/replaced by 'awesome'"; # Converted to throw 2025-10-27
   awf = throw "'awf' has been removed as the upstream project was archived in 2021"; # Added 2025-10-03
