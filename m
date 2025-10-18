From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] padthv1: move to by-name/
Date: Sat, 18 Oct 2025 15:24:53 +0000
Message-ID: <453254.patch.a8c5d2b93d09@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/a8c5d2b93d0912a12e533d7bff780a307ad696e9
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/padthv1/default.nix | 50 ---------------------
 pkgs/by-name/pa/padthv1/package.nix         | 50 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/audio/padthv1/default.nix
 create mode 100644 pkgs/by-name/pa/padthv1/package.nix

diff --git a/pkgs/applications/audio/padthv1/default.nix b/pkgs/applications/audio/padthv1/default.nix
deleted file mode 100644
index 754bb91b39ec..000000000000
--- a/pkgs/applications/audio/padthv1/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  pkg-config,
-  libjack2,
-  alsa-lib,
-  libsndfile,
-  liblo,
-  lv2,
-  qt5,
-  fftwFloat,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "padthv1";
-  version = "1.3.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/padthv1/padthv1-${finalAttrs.version}.tar.gz";
-    hash = "sha256-sXpJjD79+rLrWHwpAxACjR+8KVGbQss8qKGMTN7nb9M=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    qt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libjack2
-    alsa-lib
-    libsndfile
-    liblo
-    lv2
-    qt5.qtbase
-    qt5.qttools
-    fftwFloat
-  ];
-
-  meta = {
-    description = "Polyphonic additive synthesizer";
-    mainProgram = "padthv1_jack";
-    homepage = "http://padthv1.sourceforge.net/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.magnetophon ];
-  };
-})
diff --git a/pkgs/by-name/pa/padthv1/package.nix b/pkgs/by-name/pa/padthv1/package.nix
new file mode 100644
index 000000000000..754bb91b39ec
--- /dev/null
+++ b/pkgs/by-name/pa/padthv1/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  libjack2,
+  alsa-lib,
+  libsndfile,
+  liblo,
+  lv2,
+  qt5,
+  fftwFloat,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "padthv1";
+  version = "1.3.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/padthv1/padthv1-${finalAttrs.version}.tar.gz";
+    hash = "sha256-sXpJjD79+rLrWHwpAxACjR+8KVGbQss8qKGMTN7nb9M=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libjack2
+    alsa-lib
+    libsndfile
+    liblo
+    lv2
+    qt5.qtbase
+    qt5.qttools
+    fftwFloat
+  ];
+
+  meta = {
+    description = "Polyphonic additive synthesizer";
+    mainProgram = "padthv1_jack";
+    homepage = "http://padthv1.sourceforge.net/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.magnetophon ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48139b2bf2de..58e1df9f9952 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3718,8 +3718,6 @@ with pkgs;
 
   packagekit = callPackage ../tools/package-management/packagekit { };
 
-  padthv1 = libsForQt5.callPackage ../applications/audio/padthv1 { };
-
   pagefind = libsForQt5.callPackage ../applications/misc/pagefind { };
 
   pakcs = callPackage ../development/compilers/pakcs { };
