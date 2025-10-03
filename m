From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] svxlink: migrate to by-name
Date: Fri, 03 Oct 2025 21:09:41 +0000
Message-ID: <448338.patch.88ff20cd4452@nixpkgs.nixlore.dev>
In-Reply-To: <448338@nixpkgs.nixlore.dev>
References: <448338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448338/commits/88ff20cd445287cad9a8d2687fc73a7073aba0e7
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/svxlink/default.nix | 102 --------------------
 pkgs/by-name/sv/svxlink/package.nix         | 100 +++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   2 -
 3 files changed, 100 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/applications/radio/svxlink/default.nix
 create mode 100644 pkgs/by-name/sv/svxlink/package.nix

diff --git a/pkgs/applications/radio/svxlink/default.nix b/pkgs/applications/radio/svxlink/default.nix
deleted file mode 100644
index e3db5ce7eb2f..000000000000
--- a/pkgs/applications/radio/svxlink/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  pkg-config,
-  fetchFromGitHub,
-  makeDesktopItem,
-  alsa-lib,
-  speex,
-  libopus,
-  curl,
-  gsm,
-  libgcrypt,
-  libsigcxx,
-  popt,
-  qtbase,
-  qttools,
-  wrapQtAppsHook,
-  rtl-sdr,
-  tcl,
-  doxygen,
-  groff,
-  jsoncpp,
-}:
-
-let
-  desktopItem = makeDesktopItem rec {
-    name = "Qtel";
-    exec = "qtel";
-    icon = "qtel";
-    desktopName = name;
-    genericName = "EchoLink Client";
-    categories = [
-      "HamRadio"
-      "Qt"
-      "Network"
-    ];
-  };
-
-in
-stdenv.mkDerivation rec {
-  pname = "svxlink";
-  version = "25.05.1";
-
-  src = fetchFromGitHub {
-    owner = "sm0svx";
-    repo = "svxlink";
-    tag = version;
-    hash = "sha256-OyAR/6heGX6J53p6x+ZPXY6nzSv22umMTg0ISlWcjp8=";
-  };
-
-  cmakeFlags = [
-    "-DDO_INSTALL_CHOWN=NO"
-    "-DRTLSDR_LIBRARIES=${rtl-sdr}/lib/librtlsdr.so"
-    "-DRTLSDR_INCLUDE_DIRS=${rtl-sdr}/include"
-    "../src"
-  ];
-
-  dontWrapQtApps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    doxygen
-    groff
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    curl
-    gsm
-    libgcrypt
-    libsigcxx
-    libopus
-    popt
-    qtbase
-    qttools
-    rtl-sdr
-    speex
-    tcl
-    jsoncpp
-  ];
-
-  postInstall = ''
-    rm -rf $out/share/applications
-    ln -s ${desktopItem}/share/applications $out/share/applications
-    wrapQtApp $out/bin/qtel
-  '';
-
-  meta = {
-    description = "Advanced repeater controller and EchoLink software";
-    longDescription = ''
-      Advanced repeater controller and EchoLink software for Linux including a
-      GUI, Qtel - The Qt EchoLink client
-    '';
-    homepage = "http://www.svxlink.org/";
-    license = with lib.licenses; [ gpl2 ];
-    maintainers = with lib.maintainers; [ zaninime ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/sv/svxlink/package.nix b/pkgs/by-name/sv/svxlink/package.nix
new file mode 100644
index 000000000000..b83751ef2a77
--- /dev/null
+++ b/pkgs/by-name/sv/svxlink/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  pkg-config,
+  fetchFromGitHub,
+  makeDesktopItem,
+  alsa-lib,
+  speex,
+  libopus,
+  curl,
+  gsm,
+  libgcrypt,
+  libsigcxx,
+  popt,
+  qt5,
+  rtl-sdr,
+  tcl,
+  doxygen,
+  groff,
+  jsoncpp,
+}:
+
+let
+  desktopItem = makeDesktopItem rec {
+    name = "Qtel";
+    exec = "qtel";
+    icon = "qtel";
+    desktopName = name;
+    genericName = "EchoLink Client";
+    categories = [
+      "HamRadio"
+      "Qt"
+      "Network"
+    ];
+  };
+
+in
+stdenv.mkDerivation rec {
+  pname = "svxlink";
+  version = "25.05.1";
+
+  src = fetchFromGitHub {
+    owner = "sm0svx";
+    repo = "svxlink";
+    tag = version;
+    hash = "sha256-OyAR/6heGX6J53p6x+ZPXY6nzSv22umMTg0ISlWcjp8=";
+  };
+
+  cmakeFlags = [
+    "-DDO_INSTALL_CHOWN=NO"
+    "-DRTLSDR_LIBRARIES=${rtl-sdr}/lib/librtlsdr.so"
+    "-DRTLSDR_INCLUDE_DIRS=${rtl-sdr}/include"
+    "../src"
+  ];
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    doxygen
+    groff
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    curl
+    gsm
+    libgcrypt
+    libsigcxx
+    libopus
+    popt
+    qt5.qtbase
+    qt5.qttools
+    rtl-sdr
+    speex
+    tcl
+    jsoncpp
+  ];
+
+  postInstall = ''
+    rm -rf $out/share/applications
+    ln -s ${desktopItem}/share/applications $out/share/applications
+    wrapQtApp $out/bin/qtel
+  '';
+
+  meta = {
+    description = "Advanced repeater controller and EchoLink software";
+    longDescription = ''
+      Advanced repeater controller and EchoLink software for Linux including a
+      GUI, Qtel - The Qt EchoLink client
+    '';
+    homepage = "http://www.svxlink.org/";
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = with lib.maintainers; [ zaninime ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 069ee2a27620..1082b5321cb4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8895,8 +8895,6 @@ with pkgs;
 
   structuresynth = libsForQt5.callPackage ../development/libraries/structuresynth { };
 
-  svxlink = libsForQt5.callPackage ../applications/radio/svxlink { };
-
   szurubooru = callPackage ../servers/web-apps/szurubooru { };
 
   tclap = tclap_1_2;
