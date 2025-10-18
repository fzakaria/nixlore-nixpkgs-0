From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/29] tony: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:56 +0000
Message-ID: <453254.patch.918709a9136b@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/918709a9136b3d3cab2d83086771ac4a6dad5b3a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tony/default.nix | 104 -----------------------
 pkgs/by-name/to/tony/package.nix         | 102 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |   2 -
 3 files changed, 102 insertions(+), 106 deletions(-)
 delete mode 100644 pkgs/applications/audio/tony/default.nix
 create mode 100644 pkgs/by-name/to/tony/package.nix

diff --git a/pkgs/applications/audio/tony/default.nix b/pkgs/applications/audio/tony/default.nix
deleted file mode 100644
index 643228bfad91..000000000000
--- a/pkgs/applications/audio/tony/default.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch2,
-  pkg-config,
-  wrapQtAppsHook,
-  alsa-lib,
-  boost,
-  bzip2,
-  fftw,
-  fftwFloat,
-  libX11,
-  libfishsound,
-  libid3tag,
-  libjack2,
-  liblo,
-  libmad,
-  libogg,
-  liboggz,
-  libpulseaudio,
-  libsamplerate,
-  libsndfile,
-  lrdf,
-  opusfile,
-  qtbase,
-  qtsvg,
-  rubberband,
-  serd,
-  sord,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tony";
-  version = "2.1.1";
-
-  src = fetchurl {
-    url = "https://code.soundsoftware.ac.uk/attachments/download/2616/${pname}-${version}.tar.gz";
-    sha256 = "03g2bmlj08lmgvh54dyd635xccjn730g4wwlhpvsw04bffz8b7fp";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/sonic-visualiser/svcore/commit/5a7b517e43b7f0b3f03b7fc3145102cf4e5b0ffc.patch";
-      stripLen = 1;
-      extraPrefix = "svcore/";
-      sha256 = "sha256-DOCdQqCihkR0g/6m90DbJxw00QTpyVmFzCxagrVWKiI=";
-    })
-    (fetchpatch2 {
-      url = "https://github.com/sonic-visualiser/svgui/commit/5b6417891cff5cc614e8c96664d68674eb12b191.patch";
-      stripLen = 1;
-      extraPrefix = "svgui/";
-      excludes = [ "svgui/widgets/CSVExportDialog.cpp" ];
-      sha256 = "sha256-pBCtoMXgjreUm/D0pl6+R9x1Ovwwwj8Ohv994oMX8XA=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    boost
-    bzip2
-    fftw
-    fftwFloat
-    libX11
-    libfishsound
-    libid3tag
-    libjack2
-    liblo
-    libmad
-    libogg
-    liboggz
-    libpulseaudio
-    libsamplerate
-    libsndfile
-    lrdf
-    opusfile
-    qtbase
-    qtsvg
-    rubberband
-    serd
-    sord
-  ];
-
-  # comment out the tests
-  preConfigure = ''
-    sed -i 's/sub_test_svcore_/#sub_test_svcore_/' tony.pro
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Pitch and note annotation of unaccompanied melody";
-    mainProgram = "tony";
-    homepage = "https://www.sonicvisualiser.org/tony/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/to/tony/package.nix b/pkgs/by-name/to/tony/package.nix
new file mode 100644
index 000000000000..d2a8d6abd115
--- /dev/null
+++ b/pkgs/by-name/to/tony/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch2,
+  pkg-config,
+  alsa-lib,
+  boost,
+  bzip2,
+  fftw,
+  fftwFloat,
+  libX11,
+  libfishsound,
+  libid3tag,
+  libjack2,
+  liblo,
+  libmad,
+  libogg,
+  liboggz,
+  libpulseaudio,
+  libsamplerate,
+  libsndfile,
+  lrdf,
+  opusfile,
+  rubberband,
+  serd,
+  sord,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tony";
+  version = "2.1.1";
+
+  src = fetchurl {
+    url = "https://code.soundsoftware.ac.uk/attachments/download/2616/tony-${finalAttrs.version}.tar.gz";
+    sha256 = "03g2bmlj08lmgvh54dyd635xccjn730g4wwlhpvsw04bffz8b7fp";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/sonic-visualiser/svcore/commit/5a7b517e43b7f0b3f03b7fc3145102cf4e5b0ffc.patch";
+      stripLen = 1;
+      extraPrefix = "svcore/";
+      hash = "sha256-DOCdQqCihkR0g/6m90DbJxw00QTpyVmFzCxagrVWKiI=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/sonic-visualiser/svgui/commit/5b6417891cff5cc614e8c96664d68674eb12b191.patch";
+      stripLen = 1;
+      extraPrefix = "svgui/";
+      excludes = [ "svgui/widgets/CSVExportDialog.cpp" ];
+      hash = "sha256-pBCtoMXgjreUm/D0pl6+R9x1Ovwwwj8Ohv994oMX8XA=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    boost
+    bzip2
+    fftw
+    fftwFloat
+    libX11
+    libfishsound
+    libid3tag
+    libjack2
+    liblo
+    libmad
+    libogg
+    liboggz
+    libpulseaudio
+    libsamplerate
+    libsndfile
+    lrdf
+    opusfile
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    rubberband
+    serd
+    sord
+  ];
+
+  # comment out the tests
+  preConfigure = ''
+    sed -i 's/sub_test_svcore_/#sub_test_svcore_/' tony.pro
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Pitch and note annotation of unaccompanied melody";
+    mainProgram = "tony";
+    homepage = "https://www.sonicvisualiser.org/tony/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ orivej ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d9a84fdd3f5..4d7df523b0c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12634,8 +12634,6 @@ with pkgs;
     inherit (linuxPackages) x86_energy_perf_policy;
   };
 
-  tony = libsForQt5.callPackage ../applications/audio/tony { };
-
   trustedqsl = tqsl; # Alias added 2019-02-10
 
   libtransmission_3 = transmission_3.override {
