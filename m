From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] samplv1: move to by-name/
Date: Tue, 21 Oct 2025 00:10:32 +0000
Message-ID: <454032.patch.62c2b9c6f156@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/62c2b9c6f1560b1cb4005c1006bb47448f7a9027
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/samplv1/default.nix | 54 ---------------------
 pkgs/by-name/sa/samplv1/package.nix         | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 51 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/audio/samplv1/default.nix
 create mode 100644 pkgs/by-name/sa/samplv1/package.nix

diff --git a/pkgs/applications/audio/samplv1/default.nix b/pkgs/applications/audio/samplv1/default.nix
deleted file mode 100644
index c15e62c3612a..000000000000
--- a/pkgs/applications/audio/samplv1/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libjack2,
-  alsa-lib,
-  liblo,
-  libsndfile,
-  lv2,
-  qtbase,
-  qttools,
-  rubberband,
-  wrapQtAppsHook,
-  cmake,
-  qtsvg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "samplv1";
-  version = "1.3.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/samplv1/samplv1-${version}.tar.gz";
-    hash = "sha256-YCxt9RAP02uAigddA6HjBt2ryM6MyOtI3L2eLg0AhFg=";
-  };
-
-  nativeBuildInputs = [
-    qttools
-    pkg-config
-    wrapQtAppsHook
-    cmake
-  ];
-
-  buildInputs = [
-    libjack2
-    alsa-lib
-    liblo
-    libsndfile
-    lv2
-    qtbase
-    rubberband
-    qtsvg
-  ];
-
-  meta = {
-    description = "Old-school all-digital polyphonic sampler synthesizer with stereo fx";
-    mainProgram = "samplv1_jack";
-    homepage = "http://samplv1.sourceforge.net/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/sa/samplv1/package.nix b/pkgs/by-name/sa/samplv1/package.nix
new file mode 100644
index 000000000000..9991c26e50db
--- /dev/null
+++ b/pkgs/by-name/sa/samplv1/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libjack2,
+  alsa-lib,
+  liblo,
+  libsndfile,
+  lv2,
+  rubberband,
+  cmake,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "samplv1";
+  version = "1.3.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/samplv1/samplv1-${finalAttrs.version}.tar.gz";
+    hash = "sha256-YCxt9RAP02uAigddA6HjBt2ryM6MyOtI3L2eLg0AhFg=";
+  };
+
+  nativeBuildInputs = [
+    kdePackages.qttools
+    pkg-config
+    kdePackages.wrapQtAppsHook
+    cmake
+  ];
+
+  buildInputs = [
+    libjack2
+    alsa-lib
+    liblo
+    libsndfile
+    lv2
+    kdePackages.qtbase
+    rubberband
+    kdePackages.qtsvg
+  ];
+
+  meta = {
+    description = "Old-school all-digital polyphonic sampler synthesizer with stereo fx";
+    mainProgram = "samplv1_jack";
+    homepage = "http://samplv1.sourceforge.net/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e7eadd6cb59..214bea99b2ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13104,8 +13104,6 @@ with pkgs;
     stdenv = llvmPackages.stdenv;
   };
 
-  samplv1 = qt6.callPackage ../applications/audio/samplv1 { };
-
   beancount = with python3.pkgs; toPythonApplication beancount;
 
   beancount_2 = with python3.pkgs; toPythonApplication beancount_2;
