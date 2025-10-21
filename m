From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/32] mt32emu-qt: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:20 +0000
Message-ID: <454032.patch.72641301aef9@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/72641301aef9fbd5376f231f78b8f9a2821613bc
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/munt/mt32emu-qt.nix | 78 ---------------------
 pkgs/by-name/mt/mt32emu-qt/package.nix      | 74 +++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 74 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/audio/munt/mt32emu-qt.nix
 create mode 100644 pkgs/by-name/mt/mt32emu-qt/package.nix

diff --git a/pkgs/applications/audio/munt/mt32emu-qt.nix b/pkgs/applications/audio/munt/mt32emu-qt.nix
deleted file mode 100644
index ca2d22cc8071..000000000000
--- a/pkgs/applications/audio/munt/mt32emu-qt.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkDerivation,
-  fetchFromGitHub,
-  alsa-lib,
-  cmake,
-  libpulseaudio,
-  libmt32emu,
-  pkg-config,
-  portaudio,
-  qtbase,
-  qtmultimedia,
-  withJack ? stdenv.hostPlatform.isUnix,
-  libjack2,
-}:
-
-let
-  char2underscore = char: str: lib.replaceStrings [ char ] [ "_" ] str;
-in
-mkDerivation rec {
-  pname = "mt32emu-qt";
-  version = "1.11.1";
-
-  src = fetchFromGitHub {
-    owner = "munt";
-    repo = "munt";
-    rev = "${char2underscore "-" pname}_${char2underscore "." version}";
-    sha256 = "sha256-PqYPYnKPlnU3PByxksBscl4GqDRllQdmD6RWpy/Ura0=";
-  };
-
-  postPatch = ''
-    sed -i -e '/add_subdirectory(mt32emu)/d' CMakeLists.txt
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    libmt32emu
-    portaudio
-    qtbase
-    qtmultimedia
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    libpulseaudio
-  ]
-  ++ lib.optional withJack libjack2;
-
-  cmakeFlags = [
-    "-Dmt32emu-qt_USE_PULSEAUDIO_DYNAMIC_LOADING=OFF"
-    "-Dmunt_WITH_MT32EMU_QT=ON"
-    "-Dmunt_WITH_MT32EMU_SMF2WAV=OFF"
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir $out/Applications
-    mv $out/bin/${pname}.app $out/Applications/
-    ln -s $out/{Applications/${pname}.app/Contents/MacOS,bin}/${pname}
-  '';
-
-  meta = with lib; {
-    homepage = "https://munt.sourceforge.net/";
-    description = "Synthesizer application built on Qt and libmt32emu";
-    mainProgram = "mt32emu-qt";
-    longDescription = ''
-      mt32emu-qt is a synthesiser application that facilitates both realtime
-      synthesis and conversion of pre-recorded SMF files to WAVE making use of
-      the mt32emu library and the Qt framework.
-    '';
-    license = with licenses; [ gpl3Plus ];
-    maintainers = with maintainers; [ OPNA2608 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/mt/mt32emu-qt/package.nix b/pkgs/by-name/mt/mt32emu-qt/package.nix
new file mode 100644
index 000000000000..a7eb6f529ca3
--- /dev/null
+++ b/pkgs/by-name/mt/mt32emu-qt/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  cmake,
+  libpulseaudio,
+  libmt32emu,
+  pkg-config,
+  portaudio,
+  withJack ? stdenv.hostPlatform.isUnix,
+  libjack2,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mt32emu-qt";
+  version = "1.11.1";
+
+  src = fetchFromGitHub {
+    owner = "munt";
+    repo = "munt";
+    tag = "mt32emu_qt_${lib.replaceString "." "_" finalAttrs.version}";
+    hash = "sha256-PqYPYnKPlnU3PByxksBscl4GqDRllQdmD6RWpy/Ura0=";
+  };
+
+  postPatch = ''
+    sed -i -e '/add_subdirectory(mt32emu)/d' CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libmt32emu
+    portaudio
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libpulseaudio
+  ]
+  ++ lib.optional withJack libjack2;
+
+  cmakeFlags = [
+    "-Dmt32emu-qt_USE_PULSEAUDIO_DYNAMIC_LOADING=OFF"
+    "-Dmunt_WITH_MT32EMU_QT=ON"
+    "-Dmunt_WITH_MT32EMU_SMF2WAV=OFF"
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir $out/Applications
+    mv $out/bin/mt32emu-qt.app $out/Applications/
+    ln -s $out/{Applications/mt32emu-qt.app/Contents/MacOS,bin}/mt32emu-qt
+  '';
+
+  meta = {
+    homepage = "https://munt.sourceforge.net/";
+    description = "Synthesizer application built on Qt and libmt32emu";
+    mainProgram = "mt32emu-qt";
+    longDescription = ''
+      mt32emu-qt is a synthesiser application that facilitates both realtime
+      synthesis and conversion of pre-recorded SMF files to WAVE making use of
+      the mt32emu library and the Qt framework.
+    '';
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5bb892fea6d..1098b9c343ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11377,8 +11377,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  mt32emu-qt = libsForQt5.callPackage ../applications/audio/munt/mt32emu-qt.nix { };
-
   pass2csv = python3Packages.callPackage ../tools/security/pass2csv { };
 
   pinboard = with python3Packages; toPythonApplication pinboard;
