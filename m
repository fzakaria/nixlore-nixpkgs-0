From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/29] drumkv1: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:55 +0000
Message-ID: <453254.patch.65d38452b557@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/65d38452b55747c858c9f2b3f3b7b78661f1ce4f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/drumkv1/default.nix | 58 ---------------------
 pkgs/by-name/dr/drumkv1/package.nix         | 58 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/audio/drumkv1/default.nix
 create mode 100644 pkgs/by-name/dr/drumkv1/package.nix

diff --git a/pkgs/applications/audio/drumkv1/default.nix b/pkgs/applications/audio/drumkv1/default.nix
deleted file mode 100644
index b26d02a76362..000000000000
--- a/pkgs/applications/audio/drumkv1/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  stdenv,
-  lib,
-  pkg-config,
-  fetchurl,
-  cmake,
-  libjack2,
-  alsa-lib,
-  libsndfile,
-  liblo,
-  lv2,
-  qt6,
-  xorg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "drumkv1";
-  version = "1.3.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/drumkv1/drumkv1-${version}.tar.gz";
-    hash = "sha256-Z9F9lbLSAJRlVh7tnSMNTlK7FiZhhlVfeHPlbbVuWXk=";
-  };
-
-  buildInputs = [
-    libjack2
-    alsa-lib
-    libsndfile
-    liblo
-    lv2
-    xorg.libX11
-    qt6.qtbase
-    qt6.qtwayland
-    qt6.qtsvg
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    qt6.wrapQtAppsHook
-  ];
-
-  cmakeFlags = [
-    # disable experimental feature "LV2 port change request"
-    "-DCONFIG_LV2_PORT_CHANGE_REQUEST=false"
-    # override libdir -- temporary until upstream fixes CMakeLists.txt
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-  ];
-
-  meta = with lib; {
-    description = "Old-school drum-kit sampler synthesizer with stereo fx";
-    mainProgram = "drumkv1_jack";
-    homepage = "http://drumkv1.sourceforge.net/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.theredstonedev ];
-  };
-}
diff --git a/pkgs/by-name/dr/drumkv1/package.nix b/pkgs/by-name/dr/drumkv1/package.nix
new file mode 100644
index 000000000000..c7b30b6e4310
--- /dev/null
+++ b/pkgs/by-name/dr/drumkv1/package.nix
@@ -0,0 +1,58 @@
+{
+  stdenv,
+  lib,
+  pkg-config,
+  fetchurl,
+  cmake,
+  libjack2,
+  alsa-lib,
+  libsndfile,
+  liblo,
+  lv2,
+  qt6,
+  xorg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "drumkv1";
+  version = "1.3.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/drumkv1/drumkv1-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Z9F9lbLSAJRlVh7tnSMNTlK7FiZhhlVfeHPlbbVuWXk=";
+  };
+
+  buildInputs = [
+    libjack2
+    alsa-lib
+    libsndfile
+    liblo
+    lv2
+    xorg.libX11
+    qt6.qtbase
+    qt6.qtwayland
+    qt6.qtsvg
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  cmakeFlags = [
+    # disable experimental feature "LV2 port change request"
+    "-DCONFIG_LV2_PORT_CHANGE_REQUEST=false"
+    # override libdir -- temporary until upstream fixes CMakeLists.txt
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  meta = {
+    description = "Old-school drum-kit sampler synthesizer with stereo fx";
+    mainProgram = "drumkv1_jack";
+    homepage = "http://drumkv1.sourceforge.net/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ theredstonedev ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e6fe706bbc1..1d9a84fdd3f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13179,8 +13179,6 @@ with pkgs;
   cri-o = callPackage ../applications/virtualization/cri-o/wrapper.nix { };
   cri-o-unwrapped = callPackage ../applications/virtualization/cri-o { };
 
-  drumkv1 = libsForQt5.callPackage ../applications/audio/drumkv1 { };
-
   phonemizer = with python3Packages; toPythonApplication phonemizer;
 
   ### GAMES
