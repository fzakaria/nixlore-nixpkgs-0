From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] sigdigger: migrate to by-name
Date: Thu, 16 Apr 2026 14:05:17 +0000
Message-ID: <510598.patch.e5af81da7a30@nixpkgs.nixlore.dev>
In-Reply-To: <510598@nixpkgs.nixlore.dev>
References: <510598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510598/commits/e5af81da7a30152278cb56147f5d6932121592a9
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/sigdigger/default.nix | 64 -------------------
 pkgs/by-name/si/sigdigger/package.nix         | 62 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 62 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/radio/sigdigger/default.nix
 create mode 100644 pkgs/by-name/si/sigdigger/package.nix

diff --git a/pkgs/applications/radio/sigdigger/default.nix b/pkgs/applications/radio/sigdigger/default.nix
deleted file mode 100644
index 36c8c2f82a75..000000000000
--- a/pkgs/applications/radio/sigdigger/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  qtbase,
-  pkg-config,
-  sigutils,
-  fftwSinglePrec,
-  suwidgets,
-  wrapQtAppsHook,
-  suscan,
-  libsndfile,
-  soapysdr-with-plugins,
-  libxml2,
-  volk,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sigdigger";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "BatchDrake";
-    repo = "SigDigger";
-    rev = "v${version}";
-    sha256 = "sha256-dS+Fc0iQz7GIlGaR556Ur/EQh3Uzhqm9uBW42IuEqoE=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    sigutils
-    fftwSinglePrec
-    suwidgets
-    suscan
-    libsndfile
-    libxml2
-    volk
-    soapysdr-with-plugins
-  ];
-
-  qmakeFlags = [
-    "SUWIDGETS_PREFIX=${suwidgets}"
-    "SigDigger.pro"
-  ];
-
-  meta = {
-    description = "Qt-based digital signal analyzer, using Suscan core and Sigutils DSP library";
-    mainProgram = "SigDigger";
-    homepage = "https://github.com/BatchDrake/SigDigger";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      polygon
-      oxapentane
-    ];
-  };
-}
diff --git a/pkgs/by-name/si/sigdigger/package.nix b/pkgs/by-name/si/sigdigger/package.nix
new file mode 100644
index 000000000000..17f8c2f2bfa3
--- /dev/null
+++ b/pkgs/by-name/si/sigdigger/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  pkg-config,
+  sigutils,
+  fftwSinglePrec,
+  suwidgets,
+  suscan,
+  libsndfile,
+  soapysdr-with-plugins,
+  libxml2,
+  volk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sigdigger";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "BatchDrake";
+    repo = "SigDigger";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-dS+Fc0iQz7GIlGaR556Ur/EQh3Uzhqm9uBW42IuEqoE=";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    sigutils
+    fftwSinglePrec
+    suwidgets
+    suscan
+    libsndfile
+    libxml2
+    volk
+    soapysdr-with-plugins
+  ];
+
+  qmakeFlags = [
+    "SUWIDGETS_PREFIX=${suwidgets}"
+    "SigDigger.pro"
+  ];
+
+  meta = {
+    description = "Qt-based digital signal analyzer, using Suscan core and Sigutils DSP library";
+    mainProgram = "SigDigger";
+    homepage = "https://github.com/BatchDrake/SigDigger";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      polygon
+      oxapentane
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54c71beb8172..dd0648ea447b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7348,8 +7348,6 @@ with pkgs;
   SDL = SDL_compat;
   SDL2 = sdl2-compat;
 
-  sigdigger = libsForQt5.callPackage ../applications/radio/sigdigger { };
-
   sev-snp-measure = with python3Packages; toPythonApplication sev-snp-measure;
 
   graphite2 = callPackage ../development/libraries/silgraphite/graphite2.nix { };
