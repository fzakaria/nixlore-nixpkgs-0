From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/32] hqplayer-desktop: move to by-name/
Date: Tue, 21 Oct 2025 00:10:38 +0000
Message-ID: <454032.patch.3f9b9a9212d9@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/3f9b9a9212d9c5f749acc9901fb60e2a5af85b7e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/hqplayer-desktop/default.nix        | 122 ------------------
 pkgs/by-name/hq/hqplayer-desktop/package.nix  | 117 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 117 insertions(+), 124 deletions(-)
 delete mode 100644 pkgs/applications/audio/hqplayer-desktop/default.nix
 create mode 100644 pkgs/by-name/hq/hqplayer-desktop/package.nix

diff --git a/pkgs/applications/audio/hqplayer-desktop/default.nix b/pkgs/applications/audio/hqplayer-desktop/default.nix
deleted file mode 100644
index 36fc6235dad5..000000000000
--- a/pkgs/applications/audio/hqplayer-desktop/default.nix
+++ /dev/null
@@ -1,122 +0,0 @@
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
-  qtcharts,
-  qtdeclarative,
-  qtwayland,
-  qtwebengine,
-  qtwebview,
-  wavpack,
-  wrapQtAppsHook,
-}:
-
-let
-  version = "5.13.0-35";
-  srcs = {
-    aarch64-linux = fetchurl {
-      url = "https://signalyst.com/bins/bookworm/hqplayer5desktop_${version}_arm64.deb";
-      hash = "sha256-ofS+EDNHKv94GSi9DrZPUhosAZsjSuP8rQghldKZmkU=";
-    };
-    x86_64-linux = fetchurl {
-      url = "https://signalyst.com/bins/noble/hqplayer5desktop_${version}_amd64.deb";
-      hash = "sha256-ej4H7SuDMkihlJsHcvPIFSGghyqCvVY/7LbCdq6lky4=";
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
-    wrapQtAppsHook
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
-    qtcharts
-    qtdeclarative
-    qtwayland
-    qtwebengine
-    qtwebview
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
-    # pixmaps
-    mkdir -p "$out/share/pixmaps"
-    mv ./usr/share/pixmaps/* "$out/share/pixmaps"
-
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
-  meta = with lib; {
-    homepage = "https://www.signalyst.com";
-    description = "High-end upsampling multichannel software HD-audio player";
-    license = licenses.unfree;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = builtins.attrNames srcs;
-    maintainers = with maintainers; [ lovesegfault ];
-  };
-}
diff --git a/pkgs/by-name/hq/hqplayer-desktop/package.nix b/pkgs/by-name/hq/hqplayer-desktop/package.nix
new file mode 100644
index 000000000000..2b8acc8aa1ab
--- /dev/null
+++ b/pkgs/by-name/hq/hqplayer-desktop/package.nix
@@ -0,0 +1,117 @@
+{
+  stdenv,
+  alsa-lib,
+  autoPatchelfHook,
+  dpkg,
+  evince,
+  fetchurl,
+  flac,
+  lib,
+  libmicrohttpd,
+  libogg,
+  libusb-compat-0_1,
+  llvmPackages,
+  mpfr,
+  wavpack,
+  kdePackages,
+}:
+
+let
+  version = "5.13.0-35";
+  srcs = {
+    aarch64-linux = fetchurl {
+      url = "https://signalyst.com/bins/bookworm/hqplayer5desktop_${version}_arm64.deb";
+      hash = "sha256-ofS+EDNHKv94GSi9DrZPUhosAZsjSuP8rQghldKZmkU=";
+    };
+    x86_64-linux = fetchurl {
+      url = "https://signalyst.com/bins/noble/hqplayer5desktop_${version}_amd64.deb";
+      hash = "sha256-ej4H7SuDMkihlJsHcvPIFSGghyqCvVY/7LbCdq6lky4=";
+    };
+  };
+in
+stdenv.mkDerivation {
+  pname = "hqplayer-desktop";
+  inherit version;
+
+  src =
+    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    flac
+    stdenv.cc.cc.lib
+    libmicrohttpd
+    libogg
+    libusb-compat-0_1
+    llvmPackages.openmp
+    mpfr
+    kdePackages.qtcharts
+    kdePackages.qtdeclarative
+    kdePackages.qtwayland
+    kdePackages.qtwebengine
+    kdePackages.qtwebview
+    wavpack
+  ];
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # main executable
+    mkdir -p "$out"/bin
+    mv ./usr/bin/* "$out"/bin
+
+    # documentation
+    mkdir -p "$doc/share/doc/hqplayer-desktop" "$doc/share/applications"
+    mv ./usr/share/doc/hqplayer5desktop/* "$doc/share/doc/hqplayer-desktop"
+    mv ./usr/share/applications/hqplayer5desktop-manual.desktop "$doc/share/applications"
+
+    # desktop files
+    mkdir -p "$out/share/applications"
+    mv ./usr/share/applications/* "$out/share/applications"
+
+    # pixmaps
+    mkdir -p "$out/share/pixmaps"
+    mv ./usr/share/pixmaps/* "$out/share/pixmaps"
+
+    runHook postInstall
+  '';
+
+  # doc has dependencies on evince that is not required by main app
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  postInstall = ''
+    for desktopFile in $out/share/applications/hqplayer5{client,desktop}.desktop; do
+      substituteInPlace "$desktopFile" \
+        --replace /usr/bin "$out"/bin
+    done
+    substituteInPlace "$doc/share/applications/hqplayer5desktop-manual.desktop" \
+        --replace /usr/share/doc/hqplayer5desktop "$doc/share/doc/hqplayer-desktop" \
+        --replace evince "${evince}/bin/evince"
+  '';
+
+  postFixup = ''
+    patchelf --replace-needed libomp.so.5 libomp.so $out/bin/.hqplayer5*-wrapped
+  '';
+
+  meta = {
+    homepage = "https://www.signalyst.com";
+    description = "High-end upsampling multichannel software HD-audio player";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = builtins.attrNames srcs;
+    maintainers = with lib.maintainers; [ lovesegfault ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 104ff7b6ca1a..818bebe35901 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3062,8 +3062,6 @@ with pkgs;
 
   hpccm = with python3Packages; toPythonApplication hpccm;
 
-  hqplayer-desktop = qt6Packages.callPackage ../applications/audio/hqplayer-desktop { };
-
   html-proofer = callPackage ../tools/misc/html-proofer { };
 
   httpie = with python3Packages; toPythonApplication httpie;
