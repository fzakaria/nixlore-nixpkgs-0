From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amiberry: 5.7.4 -> 8.1.5
Date: Sun, 15 Mar 2026 20:22:45 +0000
Message-ID: <500194.patch.322e94440d80@nixpkgs.nixlore.dev>
In-Reply-To: <500194@nixpkgs.nixlore.dev>
References: <500194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500194/commits/322e94440d80a59074cb655c0f00409e5ea5eaa4
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amiberry/package.nix | 91 ++++++----------------------
 1 file changed, 18 insertions(+), 73 deletions(-)

diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
index ee3325d581f1..b3ba6478741d 100644
--- a/pkgs/by-name/am/amiberry/package.nix
+++ b/pkgs/by-name/am/amiberry/package.nix
@@ -2,112 +2,57 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
-  copyDesktopItems,
-  makeWrapper,
+  curl,
+  enet,
   flac,
+  libGL,
   libmpeg2,
   libmpg123,
+  libpcap,
   libpng,
   libserialport,
+  nlohmann_json,
   portmidi,
-  SDL2,
-  SDL2_image,
-  SDL2_ttf,
-  makeDesktopItem,
+  sdl3,
+  sdl3-image,
+  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amiberry";
-  version = "5.7.4";
+  version = "8.1.5";
 
   src = fetchFromGitHub {
     owner = "BlitterStudio";
     repo = "amiberry";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EOoVJYefX2pQ2Zz9bLD1RS47u/+7ZWTMwZYha0juF64=";
+    hash = "sha256-udSMQxpELpk3Shu3+weHA9S0i/WMdVnrOuLGZ0whEEI=";
   };
 
-  patches = [
-    # cmake-4 support
-    (fetchpatch {
-      name = "cmake-4.patch";
-      url = "https://github.com/BlitterStudio/amiberry/commit/dbd85a37147603875b9ca51a9409c65a26c0d60a.patch?full_index=1";
-      hash = "sha256-w8Z9yhNafbXWv3nV8GDNpks2R1+M12uG1mWWrwVaEUk=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
-    copyDesktopItems
-    makeWrapper
   ];
 
   buildInputs = [
+    curl
+    enet
     flac
+    libGL
     libmpeg2
     libmpg123
+    libpcap
     libpng
     libserialport
+    nlohmann_json
     portmidi
-    SDL2
-    SDL2_image
-    SDL2_ttf
+    sdl3
+    sdl3-image
+    zstd
   ];
 
   enableParallelBuilding = true;
 
-  # Amiberry has traditionally behaved as a "Portable" app, meaning that it was designed to expect everything
-  # under the same directory. This is not compatible with Nix package conventions.
-  # The Amiberry behavior has changed since versions 5.7.4 and 6.3.4 (see
-  # https://github.com/BlitterStudio/amiberry/wiki/FAQ#q-where-does-amiberry-look-for-its-files-can-i-change-that
-  # for more information), however this is still not compatible with Nix packaging. The AMIBERRY_DATA_DIR can go
-  # in the nix store but the Amiberry configuration files must be stored in a user writable location.
-  # Fortunately Amiberry provides environment variables for specifying these locations which we can supply with the
-  # wrapper script below.
-  # One more caveat: Amiberry expects the configuration files path (AMIBERRY_HOME_DIR) to exist, otherwise it will
-  # fall back to behaving like a "Portable" app. The wrapper below ensures that the AMIBERRY_HOME_DIR path exists,
-  # preventing that fallback.
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    cp amiberry $out/bin/
-    cp -r abr data $out/
-    install -Dm444 data/amiberry.png $out/share/icons/hicolor/256x256/apps/amiberry.png
-    wrapProgram $out/bin/amiberry \
-      --set-default AMIBERRY_DATA_DIR $out \
-      --run 'AMIBERRY_HOME_DIR="$HOME/.amiberry"' \
-      --run 'mkdir -p \
-        $AMIBERRY_HOME_DIR/kickstarts \
-        $AMIBERRY_HOME_DIR/conf \
-        $AMIBERRY_HOME_DIR/nvram \
-        $AMIBERRY_HOME_DIR/plugins \
-        $AMIBERRY_HOME_DIR/screenshots \
-        $AMIBERRY_HOME_DIR/savestates \
-        $AMIBERRY_HOME_DIR/controllers \
-        $AMIBERRY_HOME_DIR/whdboot \
-        $AMIBERRY_HOME_DIR/lha \
-        $AMIBERRY_HOME_DIR/floppies \
-        $AMIBERRY_HOME_DIR/cdroms \
-        $AMIBERRY_HOME_DIR/harddrives'
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "amiberry";
-      desktopName = "Amiberry";
-      exec = "amiberry";
-      comment = "Amiga emulator";
-      icon = "amiberry";
-      categories = [
-        "System"
-        "Emulator"
-      ];
-    })
-  ];
-
   meta = {
     homepage = "https://github.com/BlitterStudio/amiberry";
     description = "Optimized Amiga emulator for Linux/macOS";
