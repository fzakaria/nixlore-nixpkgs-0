From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/29] sonic-visualiser: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:25:01 +0000
Message-ID: <453254.patch.189ad91472bc@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/189ad91472bcaa1271b7ba92348b169475df5cd0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/sonic-visualiser/default.nix        | 92 -------------------
 pkgs/by-name/so/sonic-visualiser/package.nix  | 90 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 90 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/audio/sonic-visualiser/default.nix
 create mode 100644 pkgs/by-name/so/sonic-visualiser/package.nix

diff --git a/pkgs/applications/audio/sonic-visualiser/default.nix b/pkgs/applications/audio/sonic-visualiser/default.nix
deleted file mode 100644
index 636b902520d1..000000000000
--- a/pkgs/applications/audio/sonic-visualiser/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-# TODO add plugins having various licenses, see http://www.vamp-plugins.org/download.html
-
-{
-  lib,
-  stdenv,
-  fetchurl,
-  alsa-lib,
-  bzip2,
-  fftw,
-  libjack2,
-  libX11,
-  liblo,
-  libmad,
-  lrdf,
-  libsamplerate,
-  libsndfile,
-  pkg-config,
-  libpulseaudio,
-  qtbase,
-  qtsvg,
-  redland,
-  rubberband,
-  serd,
-  sord,
-  vamp-plugin-sdk,
-  fftwFloat,
-  capnproto,
-  liboggz,
-  libfishsound,
-  libid3tag,
-  opusfile,
-  wrapQtAppsHook,
-  meson,
-  ninja,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sonic-visualiser";
-  version = "4.5.1";
-
-  src = fetchurl {
-    url = "https://code.soundsoftware.ac.uk/attachments/download/2841/${pname}-${version}.tar.gz";
-    sha256 = "1sgg4m3035a03ldipgysz7zqfa9pqaqa4j024gyvvcwh4ml8iasr";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    libsndfile
-    qtbase
-    qtsvg
-    fftw
-    fftwFloat
-    bzip2
-    lrdf
-    rubberband
-    libsamplerate
-    vamp-plugin-sdk
-    alsa-lib
-    redland
-    serd
-    sord
-    # optional
-    libjack2
-    # portaudio
-    libpulseaudio
-    libmad
-    libfishsound
-    liblo
-    libX11
-    capnproto
-    liboggz
-    libid3tag
-    opusfile
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "View and analyse contents of music audio files";
-    homepage = "https://www.sonicvisualiser.org/";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.marcweber ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/so/sonic-visualiser/package.nix b/pkgs/by-name/so/sonic-visualiser/package.nix
new file mode 100644
index 000000000000..d78e3f0b1703
--- /dev/null
+++ b/pkgs/by-name/so/sonic-visualiser/package.nix
@@ -0,0 +1,90 @@
+# TODO add plugins having various licenses, see http://www.vamp-plugins.org/download.html
+
+{
+  lib,
+  stdenv,
+  fetchurl,
+  alsa-lib,
+  bzip2,
+  fftw,
+  libjack2,
+  libX11,
+  liblo,
+  libmad,
+  lrdf,
+  libsamplerate,
+  libsndfile,
+  pkg-config,
+  libpulseaudio,
+  redland,
+  rubberband,
+  serd,
+  sord,
+  vamp-plugin-sdk,
+  fftwFloat,
+  capnproto,
+  liboggz,
+  libfishsound,
+  libid3tag,
+  opusfile,
+  meson,
+  ninja,
+  cmake,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sonic-visualiser";
+  version = "4.5.1";
+
+  src = fetchurl {
+    url = "https://code.soundsoftware.ac.uk/attachments/download/2841/sonic-visualiser-${finalAttrs.version}.tar.gz";
+    hash = "sha256-WauIaCWQs739IwJIorDCNymH//navxsbHUCVAUYl7+k=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libsndfile
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    fftw
+    fftwFloat
+    bzip2
+    lrdf
+    rubberband
+    libsamplerate
+    vamp-plugin-sdk
+    alsa-lib
+    redland
+    serd
+    sord
+    # optional
+    libjack2
+    # portaudio
+    libpulseaudio
+    libmad
+    libfishsound
+    liblo
+    libX11
+    capnproto
+    liboggz
+    libid3tag
+    opusfile
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "View and analyse contents of music audio files";
+    homepage = "https://www.sonicvisualiser.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ marcweber ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81337614ce87..0a0a0c32b3a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12449,8 +12449,6 @@ with pkgs;
 
   socialscan = with python3.pkgs; toPythonApplication socialscan;
 
-  sonic-visualiser = libsForQt5.callPackage ../applications/audio/sonic-visualiser { };
-
   squeezelite-pulse = callPackage ../by-name/sq/squeezelite/package.nix {
     audioBackend = "pulse";
   };
