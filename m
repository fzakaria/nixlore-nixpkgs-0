From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] seq66: move to by-name/
Date: Tue, 21 Oct 2025 00:10:31 +0000
Message-ID: <454032.patch.873872959d90@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/873872959d90f6539061bdf229c76e027b1527c6
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/seq66/default.nix | 58 -----------------------
 pkgs/by-name/se/seq66/package.nix         | 56 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 56 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/audio/seq66/default.nix
 create mode 100644 pkgs/by-name/se/seq66/package.nix

diff --git a/pkgs/applications/audio/seq66/default.nix b/pkgs/applications/audio/seq66/default.nix
deleted file mode 100644
index 90ed92fa2039..000000000000
--- a/pkgs/applications/audio/seq66/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  qttools,
-  which,
-  alsa-lib,
-  libjack2,
-  liblo,
-  qtbase,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "seq66";
-  version = "0.99.21";
-
-  src = fetchFromGitHub {
-    owner = "ahlstromcj";
-    repo = "seq66";
-    rev = version;
-    hash = "sha256-0joa69nSX3lcpoRq9YToNA75Sg9dlYMGRZEfcJm9Vjg=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    qttools
-    which
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    libjack2
-    liblo
-    qtbase
-  ];
-
-  postPatch = ''
-    for d in libseq66/src libsessions/include libsessions/src seq_qt5/src seq_rtmidi/src; do
-      substituteInPlace "$d/Makefile.am" --replace-fail '$(git_info)' '${version}'
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://github.com/ahlstromcj/seq66";
-    description = "Loop based midi sequencer with Qt GUI derived from seq24 and sequencer64";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ orivej ];
-    mainProgram = "qseq66";
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/se/seq66/package.nix b/pkgs/by-name/se/seq66/package.nix
new file mode 100644
index 000000000000..0d0415ba25cb
--- /dev/null
+++ b/pkgs/by-name/se/seq66/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  which,
+  alsa-lib,
+  libjack2,
+  liblo,
+  qt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "seq66";
+  version = "0.99.21";
+
+  src = fetchFromGitHub {
+    owner = "ahlstromcj";
+    repo = "seq66";
+    tag = finalAttrs.version;
+    hash = "sha256-0joa69nSX3lcpoRq9YToNA75Sg9dlYMGRZEfcJm9Vjg=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    qt5.qttools
+    which
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libjack2
+    liblo
+    qt5.qtbase
+  ];
+
+  postPatch = ''
+    for d in libseq66/src libsessions/include libsessions/src seq_qt5/src seq_rtmidi/src; do
+      substituteInPlace "$d/Makefile.am" --replace-fail '$(git_info)' '${finalAttrs.version}'
+    done
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://github.com/ahlstromcj/seq66";
+    description = "Loop based midi sequencer with Qt GUI derived from seq24 and sequencer64";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ orivej ];
+    mainProgram = "qseq66";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9822dbf4263c..1e7eadd6cb59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12348,8 +12348,6 @@ with pkgs;
 
   scantailor-universal = callPackage ../applications/graphics/scantailor/universal.nix { };
 
-  seq66 = qt5.callPackage ../applications/audio/seq66 { };
-
   sfxr-qt = libsForQt5.callPackage ../applications/audio/sfxr-qt { };
 
   stag = callPackage ../applications/misc/stag {
