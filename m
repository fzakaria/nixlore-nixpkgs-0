From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] carla: modernize, move to by-name/
Date: Mon, 20 Oct 2025 23:38:50 +0000
Message-ID: <454022.patch.57335fb8b0c6@nixpkgs.nixlore.dev>
In-Reply-To: <454022@nixpkgs.nixlore.dev>
References: <454022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454022/commits/57335fb8b0c6735ba36db352bf01ad17d0b3ce8b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/carla/default.nix | 115 ----------------------
 pkgs/by-name/ca/carla/package.nix         | 114 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   2 -
 3 files changed, 114 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/applications/audio/carla/default.nix
 create mode 100644 pkgs/by-name/ca/carla/package.nix

diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
deleted file mode 100644
index ece20404eac8..000000000000
--- a/pkgs/applications/audio/carla/default.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  alsa-lib,
-  file,
-  fluidsynth,
-  jack2,
-  liblo,
-  libpulseaudio,
-  libsndfile,
-  pkg-config,
-  python3Packages,
-  which,
-  gtk3 ? null,
-  qtbase ? null,
-  withFrontend ? true,
-  withGtk3 ? true,
-  withQt ? true,
-  wrapQtAppsHook ? null,
-}:
-
-assert withQt -> qtbase != null;
-assert withQt -> wrapQtAppsHook != null;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "carla";
-  version = "2.5.10";
-
-  src = fetchFromGitHub {
-    owner = "falkTX";
-    repo = "carla";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-21QaFCIjGjRTcJtf2nwC5RcVJF8JgcFPIbS8apvf9tw=";
-  };
-
-  nativeBuildInputs = [
-    python3Packages.wrapPython
-    pkg-config
-    which
-    wrapQtAppsHook
-  ];
-
-  pythonPath =
-    with python3Packages;
-    [
-      rdflib
-      pyliblo3
-    ]
-    ++ lib.optional withFrontend pyqt5;
-
-  buildInputs = [
-    file
-    liblo
-    alsa-lib
-    fluidsynth
-    jack2
-    libpulseaudio
-    libsndfile
-  ]
-  ++ lib.optional withQt qtbase
-  ++ lib.optional withGtk3 gtk3;
-
-  propagatedBuildInputs = finalAttrs.pythonPath;
-
-  enableParallelBuilding = true;
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  postPatch = ''
-    # --with-appname="$0" is evaluated with $0=.carla-wrapped instead of carla. Fix that.
-    for file in $(grep -rl -- '--with-appname="$0"'); do
-        filename="$(basename -- "$file")"
-        substituteInPlace "$file" --replace-fail '--with-appname="$0"' "--with-appname=\"$filename\""
-    done
-  '';
-
-  dontWrapQtApps = true;
-  postFixup = ''
-    # Also sets program_PYTHONPATH and program_PATH variables
-    wrapPythonPrograms
-    wrapPythonProgramsIn "$out/share/carla/resources" "$out $pythonPath"
-
-    find "$out/share/carla" -maxdepth 1 -type f -not -name "*.py" -print0 | while read -d "" f; do
-      patchPythonScript "$f"
-    done
-    patchPythonScript "$out/share/carla/carla_settings.py"
-
-    for program in $out/bin/*; do
-      wrapQtApp "$program" \
-        --prefix PATH : "$program_PATH:${which}/bin" \
-        --set PYTHONNOUSERSITE true
-    done
-
-    find "$out/share/carla/resources" -maxdepth 1 -type f -not -name "*.py" -print0 | while read -d "" f; do
-      wrapQtApp "$f" \
-        --prefix PATH : "$program_PATH:${which}/bin" \
-        --set PYTHONNOUSERSITE true
-    done
-  '';
-
-  meta = with lib; {
-    homepage = "https://kx.studio/Applications:Carla";
-    description = "Audio plugin host";
-    longDescription = ''
-      It currently supports LADSPA (including LRDF), DSSI, LV2, VST2/3
-      and AU plugin formats, plus GIG, SF2 and SFZ file support.
-      It uses JACK as the default and preferred audio driver but also
-      supports native drivers like ALSA, DirectSound or CoreAudio.
-    '';
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.minijackson ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ca/carla/package.nix b/pkgs/by-name/ca/carla/package.nix
new file mode 100644
index 000000000000..bc4746fdbebb
--- /dev/null
+++ b/pkgs/by-name/ca/carla/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  file,
+  fluidsynth,
+  jack2,
+  liblo,
+  libpulseaudio,
+  libsndfile,
+  pkg-config,
+  python3Packages,
+  which,
+  gtk3 ? null,
+  withFrontend ? true,
+  withGtk3 ? true,
+  withQt ? true,
+  libsForQt5 ? null,
+}:
+
+assert withQt -> libsForQt5.qtbase != null;
+assert withQt -> libsForQt5.wrapQtAppsHook != null;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "carla";
+  version = "2.5.10";
+
+  src = fetchFromGitHub {
+    owner = "falkTX";
+    repo = "carla";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-21QaFCIjGjRTcJtf2nwC5RcVJF8JgcFPIbS8apvf9tw=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.wrapPython
+    pkg-config
+    which
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  pythonPath =
+    with python3Packages;
+    [
+      rdflib
+      pyliblo3
+    ]
+    ++ lib.optional withFrontend pyqt5;
+
+  buildInputs = [
+    file
+    liblo
+    alsa-lib
+    fluidsynth
+    jack2
+    libpulseaudio
+    libsndfile
+  ]
+  ++ lib.optional withQt libsForQt5.qtbase
+  ++ lib.optional withGtk3 gtk3;
+
+  propagatedBuildInputs = finalAttrs.pythonPath;
+
+  enableParallelBuilding = true;
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  postPatch = ''
+    # --with-appname="$0" is evaluated with $0=.carla-wrapped instead of carla. Fix that.
+    for file in $(grep -rl -- '--with-appname="$0"'); do
+        filename="$(basename -- "$file")"
+        substituteInPlace "$file" --replace-fail '--with-appname="$0"' "--with-appname=\"$filename\""
+    done
+  '';
+
+  dontWrapQtApps = true;
+  postFixup = ''
+    # Also sets program_PYTHONPATH and program_PATH variables
+    wrapPythonPrograms
+    wrapPythonProgramsIn "$out/share/carla/resources" "$out $pythonPath"
+
+    find "$out/share/carla" -maxdepth 1 -type f -not -name "*.py" -print0 | while read -d "" f; do
+      patchPythonScript "$f"
+    done
+    patchPythonScript "$out/share/carla/carla_settings.py"
+
+    for program in $out/bin/*; do
+      wrapQtApp "$program" \
+        --prefix PATH : "$program_PATH:${which}/bin" \
+        --set PYTHONNOUSERSITE true
+    done
+
+    find "$out/share/carla/resources" -maxdepth 1 -type f -not -name "*.py" -print0 | while read -d "" f; do
+      wrapQtApp "$f" \
+        --prefix PATH : "$program_PATH:${which}/bin" \
+        --set PYTHONNOUSERSITE true
+    done
+  '';
+
+  meta = {
+    homepage = "https://kx.studio/Applications:Carla";
+    description = "Audio plugin host";
+    longDescription = ''
+      It currently supports LADSPA (including LRDF), DSSI, LV2, VST2/3
+      and AU plugin formats, plus GIG, SF2 and SFZ file support.
+      It uses JACK as the default and preferred audio driver but also
+      supports native drivers like ALSA, DirectSound or CoreAudio.
+    '';
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ minijackson ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0a5f44fe3f7..ac979eb4c0fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10846,8 +10846,6 @@ with pkgs;
     confd-calico
     ;
 
-  carla = libsForQt5.callPackage ../applications/audio/carla { };
-
   cb2bib = libsForQt5.callPackage ../applications/office/cb2bib { };
 
   cbconvert-gui = cbconvert.gui;
