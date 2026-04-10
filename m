From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/59] octavePackages.ltfat: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:53 +0000
Message-ID: <508480.patch.3b4016a51e1c@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/3b4016a51e1c1d3db3ffa36ca0b354c205d499e8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/lt/ltfat/package.nix              | 58 +++++++++++++++++++
 .../octave-modules/ltfat/default.nix          | 52 -----------------
 pkgs/top-level/octave-packages.nix            | 10 ----
 3 files changed, 58 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/lt/ltfat/package.nix
 delete mode 100644 pkgs/development/octave-modules/ltfat/default.nix

diff --git a/pkgs/development/octave-modules/by-name/lt/ltfat/package.nix b/pkgs/development/octave-modules/by-name/lt/ltfat/package.nix
new file mode 100644
index 000000000000..2030654d785a
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/lt/ltfat/package.nix
@@ -0,0 +1,58 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  fftwFloat,
+  fftwLongDouble,
+  lapack,
+  blas,
+  octave,
+}:
+
+let
+  inherit (octave)
+    fftw
+    fftwSinglePrec
+    portaudio
+    jdk
+    ;
+in
+
+buildOctavePackage rec {
+  pname = "ltfat";
+  version = "2.6.0";
+
+  src = fetchurl {
+    url = "https://github.com/ltfat/ltfat/releases/download/v${version}/${pname}-${version}-of.tar.gz";
+    sha256 = "sha256-FMDZ8XFhLG7KDoUjtXvafekg6tSltwBaO0+//jMzJj4=";
+  };
+
+  buildInputs = [
+    fftw
+    fftwSinglePrec
+    fftwFloat
+    fftwLongDouble
+    lapack
+    blas
+    portaudio
+    jdk
+  ];
+
+  meta = {
+    name = "The Large Time-Frequency Analysis Toolbox";
+    homepage = "https://gnu-octave.github.io/packages/ltfat/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Toolbox for working with time-frequency analysis, wavelets and signal processing";
+    longDescription = ''
+      The Large Time/Frequency Analysis Toolbox (LTFAT) is a Matlab/Octave
+      toolbox for working with time-frequency analysis, wavelets and signal
+      processing. It is intended both as an educational and a computational
+      tool. The toolbox provides a large number of linear transforms including
+      Gabor and wavelet transforms along with routines for constructing windows
+      (filter prototypes) and routines for manipulating coefficients.
+    '';
+    # https://github.com/ltfat/ltfat/issues/203
+    broken = true;
+  };
+}
diff --git a/pkgs/development/octave-modules/ltfat/default.nix b/pkgs/development/octave-modules/ltfat/default.nix
deleted file mode 100644
index 55184905aefe..000000000000
--- a/pkgs/development/octave-modules/ltfat/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  fftw,
-  fftwSinglePrec,
-  fftwFloat,
-  fftwLongDouble,
-  lapack,
-  blas,
-  portaudio,
-  jdk,
-}:
-
-buildOctavePackage rec {
-  pname = "ltfat";
-  version = "2.6.0";
-
-  src = fetchurl {
-    url = "https://github.com/ltfat/ltfat/releases/download/v${version}/${pname}-${version}-of.tar.gz";
-    sha256 = "sha256-FMDZ8XFhLG7KDoUjtXvafekg6tSltwBaO0+//jMzJj4=";
-  };
-
-  buildInputs = [
-    fftw
-    fftwSinglePrec
-    fftwFloat
-    fftwLongDouble
-    lapack
-    blas
-    portaudio
-    jdk
-  ];
-
-  meta = {
-    name = "The Large Time-Frequency Analysis Toolbox";
-    homepage = "https://gnu-octave.github.io/packages/ltfat/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Toolbox for working with time-frequency analysis, wavelets and signal processing";
-    longDescription = ''
-      The Large Time/Frequency Analysis Toolbox (LTFAT) is a Matlab/Octave
-      toolbox for working with time-frequency analysis, wavelets and signal
-      processing. It is intended both as an educational and a computational
-      tool. The toolbox provides a large number of linear transforms including
-      Gabor and wavelet transforms along with routines for constructing windows
-      (filter prototypes) and routines for manipulating coefficients.
-    '';
-    # https://github.com/ltfat/ltfat/issues/203
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 10fd8185273b..877744dab099 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,16 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      ltfat = callPackage ../development/octave-modules/ltfat {
-        inherit (octave)
-          fftw
-          fftwSinglePrec
-          portaudio
-          jdk
-          ;
-        inherit (pkgs) fftwFloat fftwLongDouble;
-      };
-
       mapping = callPackage ../development/octave-modules/mapping { };
 
       matgeom = callPackage ../development/octave-modules/matgeom { };
