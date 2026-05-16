From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hqplayer-desktop: drop
Date: Sat, 16 May 2026 15:34:14 +0000
Message-ID: <520980.patch.7cbe64f85a52@nixpkgs.nixlore.dev>
In-Reply-To: <520980@nixpkgs.nixlore.dev>
References: <520980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520980/commits/7cbe64f85a5211c83d6cec922a992fb2555739da
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't keep old release assets so this package will just regularily break.
The maintainer @lovesegfault also seems not to maintain the package since 2021:
https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+hqplayer-desktop+is%3Aclosed+
---
 pkgs/by-name/hq/hqplayer-desktop/package.nix | 120 -------------------
 pkgs/top-level/aliases.nix                   |   1 +
 2 files changed, 1 insertion(+), 120 deletions(-)
 delete mode 100644 pkgs/by-name/hq/hqplayer-desktop/package.nix

diff --git a/pkgs/by-name/hq/hqplayer-desktop/package.nix b/pkgs/by-name/hq/hqplayer-desktop/package.nix
deleted file mode 100644
index 89555043e30d..000000000000
--- a/pkgs/by-name/hq/hqplayer-desktop/package.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  stdenv,
-  alsa-lib,
-  autoPatchelfHook,
-  dpkg,
-  evince,
-  fetchurl,
-  flac,
-  lib,
-  libmicrohttpd,
-  libogg,
-  libusb-compat-0_1,
-  llvmPackages,
-  mpfr,
-  wavpack,
-  kdePackages,
-  imagemagick,
-}:
-
-let
-  version = "5.16.2-43";
-  srcs = {
-    aarch64-linux = fetchurl {
-      url = "https://signalyst.com/bins/trixie/hqplayer5desktop_${version}_arm64.deb";
-      hash = "sha256-dmnDbFf1obuBvKSMIGFiI7fXi/5YRP23625Y+UEj+Wo=";
-    };
-    x86_64-linux = fetchurl {
-      url = "https://signalyst.com/bins/noble/hqplayer5desktop_${version}_amd64.deb";
-      hash = "sha256-WUqfMUQSVb+MSc0GyhuEMM9H6fJP/NcmpFAX46BCiPI=";
-    };
-  };
-in
-stdenv.mkDerivation {
-  pname = "hqplayer-desktop";
-  inherit version;
-
-  src =
-    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-    kdePackages.wrapQtAppsHook
-    imagemagick
-  ];
-
-  buildInputs = [
-    alsa-lib
-    flac
-    stdenv.cc.cc.lib
-    libmicrohttpd
-    libogg
-    libusb-compat-0_1
-    llvmPackages.openmp
-    mpfr
-    kdePackages.qtcharts
-    kdePackages.qtdeclarative
-    kdePackages.qtwayland
-    kdePackages.qtwebengine
-    kdePackages.qtwebview
-    wavpack
-  ];
-
-  dontPatch = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    # main executable
-    mkdir -p "$out"/bin
-    mv ./usr/bin/* "$out"/bin
-
-    # documentation
-    mkdir -p "$doc/share/doc/hqplayer-desktop" "$doc/share/applications"
-    mv ./usr/share/doc/hqplayer5desktop/* "$doc/share/doc/hqplayer-desktop"
-    mv ./usr/share/applications/hqplayer5desktop-manual.desktop "$doc/share/applications"
-
-    # desktop files
-    mkdir -p "$out/share/applications"
-    mv ./usr/share/applications/* "$out/share/applications"
-
-    # icons
-    mkdir -p $out/share/icons/hicolor/96x96/apps
-    install -D ./usr/share/pixmaps/hqplayer5client.png -t $out/share/icons/hicolor/128x128/apps
-    install -D ./usr/share/pixmaps/hqplayer5desktop.png -t $out/share/icons/hicolor/128x128/apps
-    magick ./usr/share/pixmaps/hqplayer5desktop-manual.png -resize 96x96 $out/share/icons/hicolor/96x96/apps/hqplayer5desktop-manual.png
-    runHook postInstall
-  '';
-
-  # doc has dependencies on evince that is not required by main app
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  postInstall = ''
-    for desktopFile in $out/share/applications/hqplayer5{client,desktop}.desktop; do
-      substituteInPlace "$desktopFile" \
-        --replace /usr/bin "$out"/bin
-    done
-    substituteInPlace "$doc/share/applications/hqplayer5desktop-manual.desktop" \
-        --replace /usr/share/doc/hqplayer5desktop "$doc/share/doc/hqplayer-desktop" \
-        --replace evince "${evince}/bin/evince"
-  '';
-
-  postFixup = ''
-    patchelf --replace-needed libomp.so.5 libomp.so $out/bin/.hqplayer5*-wrapped
-  '';
-
-  meta = {
-    homepage = "https://www.signalyst.com";
-    description = "High-end upsampling multichannel software HD-audio player";
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = builtins.attrNames srcs;
-    maintainers = with lib.maintainers; [ lovesegfault ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0371a18b49de..185bef3b1086 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -946,6 +946,7 @@ mapAliases {
   hostPlatform = warnAlias "'hostPlatform' has been renamed to/replaced by 'stdenv.hostPlatform'" stdenv.hostPlatform; # Converted to warning 2025-10-28
   hpmyroom = throw "hpmyroom has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
   hpp-fcl = throw "'hpp-fcl' has been renamed to/replaced by 'coal'"; # Converted to throw 2025-10-27
+  hqplayer-desktop = throw "'hqplayer-desktop' has been removed due to lack of maintenance in nixpkgs. Upstream doesn't keep old release assets which regularily broke the package."; # Added 2026-05-16
   hspellDicts = throw "'hspellDicts' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   http-prompt = throw "'http-prompt' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-26
   httperf = throw "'httperf' has been removed as it was unmaintained and broken"; # Added 2026-05-04
