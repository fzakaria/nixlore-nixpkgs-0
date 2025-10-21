From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] nootka: move to by-name/
Date: Tue, 21 Oct 2025 00:10:48 +0000
Message-ID: <454032.patch.b420ad063c7d@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/b420ad063c7dd7781c1baa593b69160626c20c3a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/nootka/default.nix | 64 ----------------------
 pkgs/by-name/no/nootka/package.nix         | 59 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 59 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/audio/nootka/default.nix
 create mode 100644 pkgs/by-name/no/nootka/package.nix

diff --git a/pkgs/applications/audio/nootka/default.nix b/pkgs/applications/audio/nootka/default.nix
deleted file mode 100644
index 88a5ed0c4301..000000000000
--- a/pkgs/applications/audio/nootka/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  alsa-lib,
-  fftwSinglePrec,
-  libjack2,
-  libpulseaudio,
-  libvorbis,
-  soundtouch,
-  qtbase,
-  qtdeclarative,
-  qtgraphicaleffects,
-  qtquickcontrols2,
-  qttools,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nootka";
-  version = "2.0.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/nootka/${pname}-${version}-source.tar.bz2";
-    sha256 = "sha256-ZHdyLZ3+TCpQ77tcNuDlN2124qLDZu9DdH5x7RI1HIs=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    alsa-lib
-    fftwSinglePrec
-    libjack2
-    libpulseaudio
-    libvorbis
-    soundtouch
-    qtbase
-    qtdeclarative
-    qtgraphicaleffects
-    qtquickcontrols2
-    qttools
-  ];
-
-  cmakeFlags = [
-    "-DCMAKE_INCLUDE_PATH=${lib.getDev libjack2}/include/jack;${lib.getDev libpulseaudio}/include/pulse"
-    "-DENABLE_JACK=ON"
-    "-DENABLE_PULSEAUDIO=ON"
-  ];
-
-  meta = with lib; {
-    description = "Application for practicing playing musical scores and ear training";
-    mainProgram = "nootka";
-    homepage = "https://nootka.sourceforge.io/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      mmlb
-      orivej
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/no/nootka/package.nix b/pkgs/by-name/no/nootka/package.nix
new file mode 100644
index 000000000000..7640384181eb
--- /dev/null
+++ b/pkgs/by-name/no/nootka/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  alsa-lib,
+  fftwSinglePrec,
+  libjack2,
+  libpulseaudio,
+  libvorbis,
+  soundtouch,
+  qt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nootka";
+  version = "2.0.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/nootka/nootka-${finalAttrs.version}-source.tar.bz2";
+    hash = "sha256-ZHdyLZ3+TCpQ77tcNuDlN2124qLDZu9DdH5x7RI1HIs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    alsa-lib
+    fftwSinglePrec
+    libjack2
+    libpulseaudio
+    libvorbis
+    soundtouch
+    qt5.qtbase
+    qt5.qtdeclarative
+    qt5.qtgraphicaleffects
+    qt5.qtquickcontrols2
+    qt5.qttools
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_INCLUDE_PATH=${lib.getDev libjack2}/include/jack;${lib.getDev libpulseaudio}/include/pulse"
+    "-DENABLE_JACK=ON"
+    "-DENABLE_PULSEAUDIO=ON"
+  ];
+
+  meta = {
+    description = "Application for practicing playing musical scores and ear training";
+    mainProgram = "nootka";
+    homepage = "https://nootka.sourceforge.io/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      mmlb
+      orivej
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38daf75b0be8..845b384b32a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11904,8 +11904,6 @@ with pkgs;
 
   ninja_1_11 = callPackage ../by-name/ni/ninja/package.nix { ninjaRelease = "1.11"; };
 
-  nootka = qt5.callPackage ../applications/audio/nootka { };
-
   opcua-client-gui = libsForQt5.callPackage ../misc/opcua-client-gui { };
 
   ostinato = libsForQt5.callPackage ../applications/networking/ostinato {
