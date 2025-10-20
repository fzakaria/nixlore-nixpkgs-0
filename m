From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] muse: move to by-name/
Date: Mon, 20 Oct 2025 23:38:51 +0000
Message-ID: <454022.patch.684209fb9993@nixpkgs.nixlore.dev>
In-Reply-To: <454022@nixpkgs.nixlore.dev>
References: <454022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454022/commits/684209fb9993878e0cb693d004d2c5774f85aef0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/muse/default.nix | 89 ------------------------
 pkgs/by-name/mu/muse/package.nix         | 88 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 88 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/applications/audio/muse/default.nix
 create mode 100644 pkgs/by-name/mu/muse/package.nix

diff --git a/pkgs/applications/audio/muse/default.nix b/pkgs/applications/audio/muse/default.nix
deleted file mode 100644
index 5bf3612596b2..000000000000
--- a/pkgs/applications/audio/muse/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  qttools,
-  wrapQtAppsHook,
-  alsa-lib,
-  dssi,
-  fluidsynth,
-  ladspaH,
-  lash,
-  libinstpatch,
-  libjack2,
-  liblo,
-  libsamplerate,
-  libsndfile,
-  lilv,
-  lrdf,
-  lv2,
-  qtsvg,
-  rtaudio,
-  rubberband,
-  sord,
-  serd,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "muse-sequencer";
-  version = "4.2.1";
-
-  src = fetchFromGitHub {
-    owner = "muse-sequencer";
-    repo = "muse";
-    rev = finalAttrs.version;
-    hash = "sha256-LxibuqopMHuKEfTWXSEXc1g3wTm2F3NQRiV71FHvaY0=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/src";
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    dssi
-    fluidsynth
-    ladspaH
-    lash
-    libinstpatch
-    libjack2
-    liblo
-    libsamplerate
-    libsndfile
-    lilv
-    lrdf
-    lv2
-    qtsvg
-    rtaudio
-    rubberband
-    sord
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [ "-I${lib.getDev serd}/include/serd-0" ];
-
-  meta = {
-    homepage = "https://muse-sequencer.github.io/";
-    description = "MIDI/Audio sequencer with recording and editing capabilities";
-    longDescription = ''
-      MusE is a MIDI/Audio sequencer with recording and editing capabilities
-      written originally by Werner Schweer now developed and maintained
-      by the MusE development team.
-
-      MusE aims to be a complete multitrack virtual studio for Linux,
-      it is published under the GNU General Public License.
-    '';
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ orivej ];
-    platforms = lib.platforms.linux;
-    mainProgram = "muse4";
-  };
-})
diff --git a/pkgs/by-name/mu/muse/package.nix b/pkgs/by-name/mu/muse/package.nix
new file mode 100644
index 000000000000..c071db84bf49
--- /dev/null
+++ b/pkgs/by-name/mu/muse/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  pkg-config,
+  alsa-lib,
+  dssi,
+  fluidsynth,
+  ladspaH,
+  lash,
+  libinstpatch,
+  libjack2,
+  liblo,
+  libsamplerate,
+  libsndfile,
+  lilv,
+  lrdf,
+  lv2,
+  qtsvg,
+  rtaudio,
+  rubberband,
+  sord,
+  serd,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "muse-sequencer";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "muse-sequencer";
+    repo = "muse";
+    rev = finalAttrs.version;
+    hash = "sha256-LxibuqopMHuKEfTWXSEXc1g3wTm2F3NQRiV71FHvaY0=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    dssi
+    fluidsynth
+    ladspaH
+    lash
+    libinstpatch
+    libjack2
+    liblo
+    libsamplerate
+    libsndfile
+    lilv
+    lrdf
+    lv2
+    qtsvg
+    rtaudio
+    rubberband
+    sord
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [ "-I${lib.getDev serd}/include/serd-0" ];
+
+  meta = {
+    homepage = "https://muse-sequencer.github.io/";
+    description = "MIDI/Audio sequencer with recording and editing capabilities";
+    longDescription = ''
+      MusE is a MIDI/Audio sequencer with recording and editing capabilities
+      written originally by Werner Schweer now developed and maintained
+      by the MusE development team.
+
+      MusE aims to be a complete multitrack virtual studio for Linux,
+      it is published under the GNU General Public License.
+    '';
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ orivej ];
+    platforms = lib.platforms.linux;
+    mainProgram = "muse4";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac979eb4c0fb..cb1a34e90b6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14294,8 +14294,6 @@ with pkgs;
 
   openlilylib-fonts = callPackage ../misc/lilypond/fonts.nix { };
 
-  muse = libsForQt5.callPackage ../applications/audio/muse { };
-
   nixDependencies = recurseIntoAttrs (
     callPackage ../tools/package-management/nix/dependencies-scope.nix { }
   );
