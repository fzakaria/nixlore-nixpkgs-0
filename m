From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] sonic-lineup: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:49 +0000
Message-ID: <453254.patch.df6943d363b3@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/df6943d363b3306bec609a2116ddca0576769707
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/sonic-lineup/default.nix            | 97 -------------------
 .../audio/sonic-lineup/match-vamp.patch       | 11 ---
 pkgs/by-name/so/sonic-lineup/match-vamp.patch | 11 +++
 pkgs/by-name/so/sonic-lineup/package.nix      | 97 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 108 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/applications/audio/sonic-lineup/default.nix
 delete mode 100644 pkgs/applications/audio/sonic-lineup/match-vamp.patch
 create mode 100644 pkgs/by-name/so/sonic-lineup/match-vamp.patch
 create mode 100644 pkgs/by-name/so/sonic-lineup/package.nix

diff --git a/pkgs/applications/audio/sonic-lineup/default.nix b/pkgs/applications/audio/sonic-lineup/default.nix
deleted file mode 100644
index 6d41c1cb7abb..000000000000
--- a/pkgs/applications/audio/sonic-lineup/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch2,
-  alsa-lib,
-  boost,
-  bzip2,
-  fftw,
-  fftwFloat,
-  libfishsound,
-  libid3tag,
-  liblo,
-  libmad,
-  liboggz,
-  libpulseaudio,
-  libsamplerate,
-  libsndfile,
-  lrdf,
-  opusfile,
-  portaudio,
-  rubberband,
-  serd,
-  sord,
-  capnproto,
-  wrapQtAppsHook,
-  pkg-config,
-  libjack2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sonic-lineup";
-  version = "1.1";
-
-  src = fetchurl {
-    url = "https://code.soundsoftware.ac.uk/attachments/download/2765/${pname}-${version}.tar.gz";
-    sha256 = "0k45k9fawcm4s5yy05x00pgww7j8m7k2cxcc7g0fn9vqy7vcbq9h";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/sonic-visualiser/svcore/commit/5a7b517e43b7f0b3f03b7fc3145102cf4e5b0ffc.patch";
-      stripLen = 1;
-      extraPrefix = "svcore/";
-      sha256 = "sha256-DOCdQqCihkR0g/6m90DbJxw00QTpyVmFzCxagrVWKiI=";
-    })
-    ./match-vamp.patch
-  ];
-
-  buildInputs = [
-    alsa-lib
-    boost
-    bzip2
-    fftw
-    fftwFloat
-    libfishsound
-    libid3tag
-    liblo
-    libmad
-    liboggz
-    libpulseaudio
-    libsamplerate
-    libsndfile
-    lrdf
-    opusfile
-    portaudio
-    rubberband
-    serd
-    sord
-    capnproto
-    libjack2
-  ];
-
-  nativeBuildInputs = [
-    capnproto # capnp
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  strictDeps = true;
-
-  enableParallelBuilding = true;
-
-  # comment out the tests
-  preConfigure = ''
-    sed -i 's/sub_test_svcore_/#sub_test_svcore_/' sonic-lineup.pro
-  '';
-
-  meta = with lib; {
-    description = "Comparative visualisation of related audio recordings";
-    mainProgram = "sonic-lineup";
-    homepage = "https://www.sonicvisualiser.org/sonic-lineup/";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.vandenoever ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/audio/sonic-lineup/match-vamp.patch b/pkgs/applications/audio/sonic-lineup/match-vamp.patch
deleted file mode 100644
index 03e9b54acd94..000000000000
--- a/pkgs/applications/audio/sonic-lineup/match-vamp.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/match/src/FullDTW.h
-+++ b/match/src/FullDTW.h
-@@ -83,7 +83,7 @@
-      * against the best-matching subsequence of s1; otherwise it is
-      * against the whole of s1.
-      */
--    std::vector<size_t> align(const featureseq_t &s1,
-+    std::vector<std::size_t> align(const featureseq_t &s1,
-                               const featureseq_t &s2);
- 
- private:
diff --git a/pkgs/by-name/so/sonic-lineup/match-vamp.patch b/pkgs/by-name/so/sonic-lineup/match-vamp.patch
new file mode 100644
index 000000000000..03e9b54acd94
--- /dev/null
+++ b/pkgs/by-name/so/sonic-lineup/match-vamp.patch
@@ -0,0 +1,11 @@
+--- a/match/src/FullDTW.h
++++ b/match/src/FullDTW.h
+@@ -83,7 +83,7 @@
+      * against the best-matching subsequence of s1; otherwise it is
+      * against the whole of s1.
+      */
+-    std::vector<size_t> align(const featureseq_t &s1,
++    std::vector<std::size_t> align(const featureseq_t &s1,
+                               const featureseq_t &s2);
+ 
+ private:
diff --git a/pkgs/by-name/so/sonic-lineup/package.nix b/pkgs/by-name/so/sonic-lineup/package.nix
new file mode 100644
index 000000000000..4a95a4a89b96
--- /dev/null
+++ b/pkgs/by-name/so/sonic-lineup/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch2,
+  alsa-lib,
+  boost,
+  bzip2,
+  fftw,
+  fftwFloat,
+  libfishsound,
+  libid3tag,
+  liblo,
+  libmad,
+  liboggz,
+  libpulseaudio,
+  libsamplerate,
+  libsndfile,
+  lrdf,
+  opusfile,
+  portaudio,
+  rubberband,
+  serd,
+  sord,
+  capnproto,
+  pkg-config,
+  libjack2,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sonic-lineup";
+  version = "1.1";
+
+  src = fetchurl {
+    url = "https://code.soundsoftware.ac.uk/attachments/download/2765/sonic-lineup-${finalAttrs.version}.tar.gz";
+    sha256 = "0k45k9fawcm4s5yy05x00pgww7j8m7k2cxcc7g0fn9vqy7vcbq9h";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/sonic-visualiser/svcore/commit/5a7b517e43b7f0b3f03b7fc3145102cf4e5b0ffc.patch";
+      stripLen = 1;
+      extraPrefix = "svcore/";
+      sha256 = "sha256-DOCdQqCihkR0g/6m90DbJxw00QTpyVmFzCxagrVWKiI=";
+    })
+    ./match-vamp.patch
+  ];
+
+  buildInputs = [
+    alsa-lib
+    boost
+    bzip2
+    fftw
+    fftwFloat
+    libfishsound
+    libid3tag
+    liblo
+    libmad
+    liboggz
+    libpulseaudio
+    libsamplerate
+    libsndfile
+    lrdf
+    opusfile
+    portaudio
+    rubberband
+    serd
+    sord
+    capnproto
+    libjack2
+  ];
+
+  nativeBuildInputs = [
+    capnproto # capnp
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  # comment out the tests
+  preConfigure = ''
+    sed -i 's/sub_test_svcore_/#sub_test_svcore_/' sonic-lineup.pro
+  '';
+
+  meta = {
+    description = "Comparative visualisation of related audio recordings";
+    mainProgram = "sonic-lineup";
+    homepage = "https://www.sonicvisualiser.org/sonic-lineup/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ vandenoever ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ede4d86314a..b1789e640bd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12467,8 +12467,6 @@ with pkgs;
 
   socialscan = with python3.pkgs; toPythonApplication socialscan;
 
-  sonic-lineup = libsForQt5.callPackage ../applications/audio/sonic-lineup { };
-
   sonic-visualiser = libsForQt5.callPackage ../applications/audio/sonic-visualiser { };
 
   squeezelite-pulse = callPackage ../by-name/sq/squeezelite/package.nix {
