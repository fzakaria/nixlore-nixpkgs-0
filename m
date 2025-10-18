From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/29] polyphone: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:45 +0000
Message-ID: <453254.patch.2d3cc35cf139@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/2d3cc35cf1398e8030105cad6a8e80bc1d554062
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/polyphone/default.nix | 74 -------------------
 pkgs/by-name/po/polyphone/package.nix         | 70 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 70 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/audio/polyphone/default.nix
 create mode 100644 pkgs/by-name/po/polyphone/package.nix

diff --git a/pkgs/applications/audio/polyphone/default.nix b/pkgs/applications/audio/polyphone/default.nix
deleted file mode 100644
index 436a690ffd62..000000000000
--- a/pkgs/applications/audio/polyphone/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  qmake,
-  qttools,
-  wrapQtAppsHook,
-  alsa-lib,
-  flac,
-  libjack2,
-  libogg,
-  libvorbis,
-  qtsvg,
-  qtwayland,
-  rtmidi,
-}:
-
-stdenv.mkDerivation rec {
-  version = "2.4.1";
-  pname = "polyphone";
-
-  src = fetchFromGitHub {
-    owner = "davy7125";
-    repo = "polyphone";
-    rev = version;
-    hash = "sha256-43EswCgNJv11Ov+4vmj2vS/yJ2atyzkRmk/SoCKYD/0=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    flac
-    libjack2
-    libogg
-    libvorbis
-    qtsvg
-    qtwayland
-    rtmidi
-  ];
-
-  preConfigure = ''
-    cd ./sources/
-  '';
-
-  postConfigure = ''
-    # Work around https://github.com/NixOS/nixpkgs/issues/214765
-    substituteInPlace Makefile \
-      --replace-fail "$(dirname $QMAKE)/lrelease" "${lib.getBin qttools}/bin/lrelease"
-  '';
-
-  qmakeFlags = [
-    "DEFINES+=USE_LOCAL_STK"
-  ];
-
-  meta = with lib; {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-    description = "Soundfont editor for creating musical instruments";
-    mainProgram = "polyphone";
-    homepage = "https://www.polyphone-soundfonts.com/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [
-      maxdamantus
-      orivej
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/po/polyphone/package.nix b/pkgs/by-name/po/polyphone/package.nix
new file mode 100644
index 000000000000..e416259aab08
--- /dev/null
+++ b/pkgs/by-name/po/polyphone/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  flac,
+  libjack2,
+  libogg,
+  libvorbis,
+  rtmidi,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.4.1";
+  pname = "polyphone";
+
+  src = fetchFromGitHub {
+    owner = "davy7125";
+    repo = "polyphone";
+    tag = finalAttrs.version;
+    hash = "sha256-43EswCgNJv11Ov+4vmj2vS/yJ2atyzkRmk/SoCKYD/0=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    kdePackages.qmake
+    kdePackages.qttools
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    flac
+    libjack2
+    libogg
+    libvorbis
+    kdePackages.qtsvg
+    kdePackages.qtwayland
+    rtmidi
+  ];
+
+  preConfigure = ''
+    cd ./sources/
+  '';
+
+  postConfigure = ''
+    # Work around https://github.com/NixOS/nixpkgs/issues/214765
+    substituteInPlace Makefile \
+      --replace-fail "$(dirname $QMAKE)/lrelease" "${lib.getBin kdePackages.qttools}/bin/lrelease"
+  '';
+
+  qmakeFlags = [
+    "DEFINES+=USE_LOCAL_STK"
+  ];
+
+  meta = {
+    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+    description = "Soundfont editor for creating musical instruments";
+    mainProgram = "polyphone";
+    homepage = "https://www.polyphone-soundfonts.com/";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      maxdamantus
+      orivej
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba55e026a1b1..a6845572ed24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12010,8 +12010,6 @@ with pkgs;
     i3Support = true;
   };
 
-  polyphone = qt6.callPackage ../applications/audio/polyphone { };
-
   scx = recurseIntoAttrs (callPackage ../os-specific/linux/scx { });
 
   shogun = callPackage ../applications/science/machine-learning/shogun {
