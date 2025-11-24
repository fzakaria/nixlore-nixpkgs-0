From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] wsjtx: move to by-name
Date: Mon, 24 Nov 2025 19:05:45 +0000
Message-ID: <464656.patch.4109efb41837@nixpkgs.nixlore.dev>
In-Reply-To: <464656@nixpkgs.nixlore.dev>
References: <464656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464656/commits/4109efb418379daedec935ca21b9d9258647301a
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/wsjtx/default.nix | 82 -----------------------
 pkgs/by-name/ws/wsjtx/package.nix         | 78 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 78 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/applications/radio/wsjtx/default.nix
 create mode 100644 pkgs/by-name/ws/wsjtx/package.nix

diff --git a/pkgs/applications/radio/wsjtx/default.nix b/pkgs/applications/radio/wsjtx/default.nix
deleted file mode 100644
index 387604e423ef..000000000000
--- a/pkgs/applications/radio/wsjtx/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  asciidoc,
-  asciidoctor,
-  cmake,
-  gitUpdater,
-  pkg-config,
-  fftw,
-  fftwFloat,
-  gfortran,
-  hamlib_4,
-  libtool,
-  libusb1,
-  qtbase,
-  qtmultimedia,
-  qtserialport,
-  qttools,
-  boost,
-  texinfo,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wsjtx";
-  version = "2.7.0";
-
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/wsjt/wsjtx";
-    rev = "wsjtx-${finalAttrs.version}";
-    hash = "sha256-AAPZTJUhz3x/28B9rk2uwFs1bkcEvaj+hOzAjpsFALQ=";
-  };
-
-  nativeBuildInputs = [
-    asciidoc
-    asciidoctor
-    cmake
-    gfortran
-    hamlib_4 # rigctl
-    libtool
-    pkg-config
-    qttools
-    texinfo
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    fftw
-    fftwFloat
-    hamlib_4
-    libusb1
-    qtbase
-    qtmultimedia
-    qtserialport
-    boost
-  ];
-
-  strictDeps = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "wsjtx-";
-    ignoredVersions = "(-rc).*";
-  };
-
-  meta = {
-    description = "Weak-signal digital communication modes for amateur radio";
-    longDescription = ''
-      WSJT-X implements communication protocols or "modes" called FT4, FT8, JT4,
-      JT9, JT65, QRA64, ISCAT, MSK144, and WSPR, as well as one called Echo for
-      detecting and measuring your own radio signals reflected from the Moon.
-      These modes were all designed for making reliable, confirmed ham radio
-      contacts under extreme weak-signal conditions.
-    '';
-    homepage = "https://wsjt.sourceforge.io";
-    license = with lib.licenses; [ gpl3Plus ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      lasandell
-      numinit
-    ];
-  };
-})
diff --git a/pkgs/by-name/ws/wsjtx/package.nix b/pkgs/by-name/ws/wsjtx/package.nix
new file mode 100644
index 000000000000..81f9ab1e51f1
--- /dev/null
+++ b/pkgs/by-name/ws/wsjtx/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  asciidoc,
+  asciidoctor,
+  cmake,
+  gitUpdater,
+  pkg-config,
+  fftw,
+  fftwFloat,
+  gfortran,
+  hamlib_4,
+  libtool,
+  libusb1,
+  qt5,
+  boost,
+  texinfo,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wsjtx";
+  version = "2.7.0";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/wsjt/wsjtx";
+    rev = "wsjtx-${finalAttrs.version}";
+    hash = "sha256-AAPZTJUhz3x/28B9rk2uwFs1bkcEvaj+hOzAjpsFALQ=";
+  };
+
+  nativeBuildInputs = [
+    asciidoc
+    asciidoctor
+    cmake
+    gfortran
+    hamlib_4 # rigctl
+    libtool
+    pkg-config
+    qt5.qttools
+    texinfo
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    fftw
+    fftwFloat
+    hamlib_4
+    libusb1
+    qt5.qtbase
+    qt5.qtmultimedia
+    qt5.qtserialport
+    boost
+  ];
+
+  strictDeps = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "wsjtx-";
+    ignoredVersions = "(-rc).*";
+  };
+
+  meta = {
+    description = "Weak-signal digital communication modes for amateur radio";
+    longDescription = ''
+      WSJT-X implements communication protocols or "modes" called FT4, FT8, JT4,
+      JT9, JT65, QRA64, ISCAT, MSK144, and WSPR, as well as one called Echo for
+      detecting and measuring your own radio signals reflected from the Moon.
+      These modes were all designed for making reliable, confirmed ham radio
+      contacts under extreme weak-signal conditions.
+    '';
+    homepage = "https://wsjt.sourceforge.io";
+    license = with lib.licenses; [ gpl3Plus ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      lasandell
+      numinit
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1566cd682797..ee02c529b77a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12496,8 +12496,6 @@ with pkgs;
 
   wrapThunderbird = callPackage ../applications/networking/mailreaders/thunderbird/wrapper.nix { };
 
-  wsjtx = qt5.callPackage ../applications/radio/wsjtx { };
-
   x2gokdriveclient = libsForQt5.callPackage ../applications/networking/remote/x2gokdriveclient { };
 
   x32edit = callPackage ../applications/audio/midas/x32edit.nix { };
