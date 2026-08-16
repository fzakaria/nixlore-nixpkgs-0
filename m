From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hqplayer-desktop: add aarch64-darwin support
Date: Sun, 16 Aug 2026 02:09:37 +0000
Message-ID: <553185.patch.f85f976733ee@nixpkgs.nixlore.dev>
In-Reply-To: <553185@nixpkgs.nixlore.dev>
References: <553185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553185/commits/f85f976733ee8adfa3efd221eb3816f58de4c0c9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hq/hqplayer-desktop/package.nix | 223 +++++++++++--------
 1 file changed, 126 insertions(+), 97 deletions(-)

diff --git a/pkgs/by-name/hq/hqplayer-desktop/package.nix b/pkgs/by-name/hq/hqplayer-desktop/package.nix
index 29cedca99979..c1a5650dbad0 100644
--- a/pkgs/by-name/hq/hqplayer-desktop/package.nix
+++ b/pkgs/by-name/hq/hqplayer-desktop/package.nix
@@ -15,6 +15,7 @@
   llvmPackages,
   mpfr,
   stdenvNoCC,
+  undmg,
   wavpack,
 }:
 
@@ -23,6 +24,7 @@ let
   latestUbuntuCodename = "noble";
   version = "6.0.2-3";
   majorVersion = lib.versions.major version;
+  compactVersion = with lib.versions; "${major version}${minor version}${patch version}";
   srcs = {
     aarch64-linux = fetchurl {
       url = "https://signalyst.com/bins/${latestDebianCodename}/hqplayer${majorVersion}desktop_${version}_arm64.deb";
@@ -32,102 +34,129 @@ let
       url = "https://signalyst.com/bins/${latestUbuntuCodename}/hqplayer${majorVersion}desktop_${version}_amd64.deb";
       hash = "sha256-Lx0E7lM7lLl44s7+T17JJmjKzdKmXJbD5iXDBJelT24=";
     };
+    aarch64-darwin = fetchurl {
+      url = "https://signalyst.com/bins/HQPlayer${majorVersion}Desktop-arm64-${compactVersion}.dmg";
+      hash = "sha256-H2F75NltbzfxC/zrVwMKALvx2ar+S0is0Nk8lsRx+Fc=";
+    };
   };
 in
-stdenvNoCC.mkDerivation {
-  pname = "hqplayer-desktop";
-  inherit version;
-
-  src = with stdenvNoCC.hostPlatform; srcs.${system} or (throw "Unsupported system: ${system}");
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-    imagemagick
-    kdePackages.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    flac
-    libmicrohttpd
-    libogg
-    libusb-compat-0_1
-    llvmPackages.openmp
-    mpfr
-    gccForLibs
-    wavpack
-  ]
-  ++ (with kdePackages; [
-    qtcharts
-    qtdeclarative
-    qtwayland
-    qtwebengine
-    qtwebview
-  ]);
-
-  # doc has dependencies on evince that is not required by main app
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D usr/bin/* --target-directory="$out"/bin
-
-    # The binary links against libomp.so.5, which is not provided by
-    # `llvmPackages.openmp`; provide it as a symlink so that
-    # `autoPatchelfHook` can resolve it.
-    mkdir -p "$out"/lib
-    ln --symbolic \
-      ${lib.getLib llvmPackages.openmp}/lib/libomp.so \
-      "$out"/lib/libomp.so.5
-    addAutoPatchelfSearchPath "$out"/lib
-
-    # documentation
-    install -Dm644 usr/share/doc/hqplayer${majorVersion}desktop/* \
-      --target-directory="$doc"/share/doc/hqplayer-desktop
-    gunzip "$doc"/share/doc/hqplayer-desktop/*.gz
-    install -Dm644 \
-      usr/share/applications/hqplayer${majorVersion}desktop-manual.desktop \
-      --target-directory="$doc"/share/applications
-
-    # desktop files
-    install -Dm644 usr/share/applications/* \
-      --target-directory="$out"/share/applications
-
-    # icons
-    install -Dm644 usr/share/pixmaps/hqplayer${majorVersion}{client,desktop}.png \
-      --target-directory="$out"/share/icons/hicolor/128x128/apps
-    mkdir --parents "$out"/share/icons/hicolor/96x96/apps
-    magick mogrify -path "$_" -resize 96x96 \
-      usr/share/pixmaps/hqplayer${majorVersion}desktop-manual.png
-
-    for desktopFile in \
-      "$out"/share/applications/hqplayer${majorVersion}{client,desktop}.desktop; do
-      substituteInPlace "$desktopFile" \
-        --replace-fail /usr/bin "$out"/bin
-    done
-
-    substituteInPlace "$doc"/share/applications/hqplayer${majorVersion}desktop-manual.desktop \
-      --replace-fail /usr/share/doc/hqplayer${majorVersion}desktop "$doc"/share/doc/hqplayer-desktop \
-      --replace-fail .pdf.gz .pdf \
-      --replace-fail evince ${lib.getExe evince}
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://www.signalyst.com";
-    description = "High-end upsampling multichannel software HD-audio player";
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = builtins.attrNames srcs;
-    maintainers = with lib.maintainers; [
-      lovesegfault
-      yiyu
-    ];
-  };
-}
+stdenvNoCC.mkDerivation (
+  {
+    pname = "hqplayer-desktop";
+    inherit version;
+
+    src = with stdenvNoCC.hostPlatform; srcs.${system} or (throw "Unsupported system: ${system}");
+
+    meta = {
+      homepage = "https://www.signalyst.com";
+      description = "High-end upsampling multichannel software HD-audio player";
+      license = lib.licenses.unfree;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      platforms = builtins.attrNames srcs;
+      maintainers = with lib.maintainers; [
+        lovesegfault
+        yiyu
+      ];
+    };
+  }
+  // (
+    if stdenvNoCC.hostPlatform.isDarwin then
+      {
+        nativeBuildInputs = [ undmg ];
+
+        setSourceRoot = ''
+          sourceRoot=HQPlayer${majorVersion}Desktop.app
+        '';
+
+        installPhase = ''
+          runHook preInstall
+
+          mkdir --parents "$out"/Applications
+          cp --recursive . "$_"/"$sourceRoot"
+
+          runHook postInstall
+        '';
+      }
+    else
+      {
+        nativeBuildInputs = [
+          autoPatchelfHook
+          dpkg
+          imagemagick
+          kdePackages.wrapQtAppsHook
+        ];
+
+        buildInputs = [
+          alsa-lib
+          flac
+          libmicrohttpd
+          libogg
+          libusb-compat-0_1
+          llvmPackages.openmp
+          mpfr
+          gccForLibs
+          wavpack
+        ]
+        ++ (with kdePackages; [
+          qtcharts
+          qtdeclarative
+          qtwayland
+          qtwebengine
+          qtwebview
+        ]);
+
+        # doc has dependencies on evince that is not required by main app
+        outputs = [
+          "out"
+          "doc"
+        ];
+
+        installPhase = ''
+          runHook preInstall
+
+          install -D usr/bin/* --target-directory="$out"/bin
+
+          # The binary links against libomp.so.5, which is not provided by
+          # `llvmPackages.openmp`; provide it as a symlink so that
+          # `autoPatchelfHook` can resolve it.
+          mkdir -p "$out"/lib
+          ln --symbolic \
+            ${lib.getLib llvmPackages.openmp}/lib/libomp.so \
+            "$out"/lib/libomp.so.5
+          addAutoPatchelfSearchPath "$out"/lib
+
+          # documentation
+          install -Dm644 usr/share/doc/hqplayer${majorVersion}desktop/* \
+            --target-directory="$doc"/share/doc/hqplayer-desktop
+          gunzip "$doc"/share/doc/hqplayer-desktop/*.gz
+          install -Dm644 \
+            usr/share/applications/hqplayer${majorVersion}desktop-manual.desktop \
+            --target-directory="$doc"/share/applications
+
+          # desktop files
+          install -Dm644 usr/share/applications/* \
+            --target-directory="$out"/share/applications
+
+          # icons
+          install -Dm644 usr/share/pixmaps/hqplayer${majorVersion}{client,desktop}.png \
+            --target-directory="$out"/share/icons/hicolor/128x128/apps
+          mkdir --parents "$out"/share/icons/hicolor/96x96/apps
+          magick mogrify -path "$_" -resize 96x96 \
+            usr/share/pixmaps/hqplayer${majorVersion}desktop-manual.png
+
+          for desktopFile in \
+            "$out"/share/applications/hqplayer${majorVersion}{client,desktop}.desktop; do
+            substituteInPlace "$desktopFile" \
+              --replace-fail /usr/bin "$out"/bin
+          done
+
+          substituteInPlace "$doc"/share/applications/hqplayer${majorVersion}desktop-manual.desktop \
+            --replace-fail /usr/share/doc/hqplayer${majorVersion}desktop "$doc"/share/doc/hqplayer-desktop \
+            --replace-fail .pdf.gz .pdf \
+            --replace-fail evince ${lib.getExe evince}
+
+          runHook postInstall
+        '';
+      }
+  )
+)
