From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] dfasma: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:24 +0000
Message-ID: <454032.patch.db37f785a819@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/db37f785a819c352879d95ad4d1d52471cea55fd
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/dfasma/default.nix | 83 ---------------------
 pkgs/by-name/df/dfasma/package.nix         | 84 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 84 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/applications/audio/dfasma/default.nix
 create mode 100644 pkgs/by-name/df/dfasma/package.nix

diff --git a/pkgs/applications/audio/dfasma/default.nix b/pkgs/applications/audio/dfasma/default.nix
deleted file mode 100644
index dd3827ab8a19..000000000000
--- a/pkgs/applications/audio/dfasma/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  fftw,
-  libsndfile,
-  qtbase,
-  qtmultimedia,
-  qmake,
-}:
-
-let
-
-  reaperFork = {
-    src = fetchFromGitHub {
-      sha256 = "07m2wf2gqyya95b65gawrnr4pvc9jyzmg6h8sinzgxlpskz93wwc";
-      rev = "39053e8896eedd7b3e8a9e9a9ffd80f1fc6ceb16";
-      repo = "REAPER";
-      owner = "gillesdegottex";
-    };
-    meta = with lib; {
-      license = licenses.asl20;
-    };
-  };
-
-  libqaudioextra = {
-    src = fetchFromGitHub {
-      sha256 = "0m6x1qm7lbjplqasr2jhnd2ndi0y6z9ybbiiixnlwfm23sp15wci";
-      rev = "9ae051989a8fed0b2f8194b1501151909a821a89";
-      repo = "libqaudioextra";
-      owner = "gillesdegottex";
-    };
-    meta = with lib; {
-      license = licenses.gpl3Plus;
-    };
-  };
-
-in
-mkDerivation rec {
-  pname = "dfasma";
-  version = "1.4.5";
-
-  src = fetchFromGitHub {
-    sha256 = "09fcyjm0hg3y51fnjax88m93im39nbynxj79ffdknsazmqw9ac0h";
-    rev = "v${version}";
-    repo = "dfasma";
-    owner = "gillesdegottex";
-  };
-
-  buildInputs = [
-    fftw
-    libsndfile
-    qtbase
-    qtmultimedia
-  ];
-
-  nativeBuildInputs = [ qmake ];
-
-  postPatch = ''
-    cp -Rv "${reaperFork.src}"/* external/REAPER
-    cp -Rv "${libqaudioextra.src}"/* external/libqaudioextra
-    substituteInPlace dfasma.pro --replace "CONFIG += file_sdif" "";
-  '';
-
-  meta = with lib; {
-    description = "Analyse and compare audio files in time and frequency";
-    mainProgram = "dfasma";
-    longDescription = ''
-      DFasma is free open-source software to compare audio files by time and
-      frequency. The comparison is first visual, using wavforms and spectra. It
-      is also possible to listen to time-frequency segments in order to allow
-      perceptual comparison. It is basically dedicated to analysis. Even though
-      there are basic functionalities to align the signals in time and
-      amplitude, this software does not aim to be an audio editor.
-    '';
-    homepage = "https://gillesdegottex.gitlab.io/dfasma-website/";
-    license = [
-      licenses.gpl3Plus
-      reaperFork.meta.license
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/df/dfasma/package.nix b/pkgs/by-name/df/dfasma/package.nix
new file mode 100644
index 000000000000..96ad53f3bb7b
--- /dev/null
+++ b/pkgs/by-name/df/dfasma/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fftw,
+  libsndfile,
+  libsForQt5,
+}:
+
+let
+
+  reaperFork = {
+    src = fetchFromGitHub {
+      sha256 = "07m2wf2gqyya95b65gawrnr4pvc9jyzmg6h8sinzgxlpskz93wwc";
+      rev = "39053e8896eedd7b3e8a9e9a9ffd80f1fc6ceb16";
+      repo = "REAPER";
+      owner = "gillesdegottex";
+    };
+    meta = with lib; {
+      license = licenses.asl20;
+    };
+  };
+
+  libqaudioextra = {
+    src = fetchFromGitHub {
+      sha256 = "0m6x1qm7lbjplqasr2jhnd2ndi0y6z9ybbiiixnlwfm23sp15wci";
+      rev = "9ae051989a8fed0b2f8194b1501151909a821a89";
+      repo = "libqaudioextra";
+      owner = "gillesdegottex";
+    };
+    meta = with lib; {
+      license = licenses.gpl3Plus;
+    };
+  };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dfasma";
+  version = "1.4.5";
+
+  src = fetchFromGitHub {
+    sha256 = "09fcyjm0hg3y51fnjax88m93im39nbynxj79ffdknsazmqw9ac0h";
+    tag = "v${finalAttrs.version}";
+    repo = "dfasma";
+    owner = "gillesdegottex";
+  };
+
+  buildInputs = [
+    fftw
+    libsndfile
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+  ];
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  postPatch = ''
+    cp -Rv "${reaperFork.src}"/* external/REAPER
+    cp -Rv "${libqaudioextra.src}"/* external/libqaudioextra
+    substituteInPlace dfasma.pro --replace "CONFIG += file_sdif" "";
+  '';
+
+  meta = {
+    description = "Analyse and compare audio files in time and frequency";
+    mainProgram = "dfasma";
+    longDescription = ''
+      DFasma is free open-source software to compare audio files by time and
+      frequency. The comparison is first visual, using wavforms and spectra. It
+      is also possible to listen to time-frequency segments in order to allow
+      perceptual comparison. It is basically dedicated to analysis. Even though
+      there are basic functionalities to align the signals in time and
+      amplitude, this software does not aim to be an audio editor.
+    '';
+    homepage = "https://gillesdegottex.gitlab.io/dfasma-website/";
+    license = [
+      lib.licenses.gpl3Plus
+      reaperFork.meta.license
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a0e4d8350ee..a820d305ac35 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10934,8 +10934,6 @@ with pkgs;
 
   inherit (callPackage ../development/tools/devpod { }) devpod devpod-desktop;
 
-  dfasma = libsForQt5.callPackage ../applications/audio/dfasma { };
-
   djv = callPackage ../by-name/dj/djv/package.nix { openexr = openexr_2; };
 
   djview4 = djview;
