From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] engauge-digitizer: migrate to by-name
Date: Thu, 02 Apr 2026 17:54:08 +0000
Message-ID: <506071.patch.f4d382182afd@nixpkgs.nixlore.dev>
In-Reply-To: <506071@nixpkgs.nixlore.dev>
References: <506071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506071/commits/f4d382182afdf082480c68effc51ce590249eb56
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../math/engauge-digitizer/default.nix        | 78 -------------------
 pkgs/by-name/en/engauge-digitizer/package.nix | 75 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 75 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/science/math/engauge-digitizer/default.nix
 create mode 100644 pkgs/by-name/en/engauge-digitizer/package.nix

diff --git a/pkgs/applications/science/math/engauge-digitizer/default.nix b/pkgs/applications/science/math/engauge-digitizer/default.nix
deleted file mode 100644
index db0c64ed1487..000000000000
--- a/pkgs/applications/science/math/engauge-digitizer/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fftw,
-  libjpeg,
-  log4cpp,
-  openjpeg,
-  libpng12,
-  poppler,
-  qtbase,
-  qt5,
-  qmake,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "engauge-digitizer";
-  version = "12.2.2";
-
-  src = fetchFromGitHub {
-    owner = "akhuettel";
-    repo = "engauge-digitizer";
-    rev = "v${version}";
-    sha256 = "sha256-Wj9o3wWbtHsEi6LFH4xDpwVR9BwcWc472jJ/QFDQZvY=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qt5.qttools
-    poppler
-    libpng12
-    openjpeg
-    openjpeg.dev
-    log4cpp
-    libjpeg
-    fftw
-  ];
-
-  qmakeFlags = [
-    "CONFIG+=jpeg2000"
-    "CONFIG+=pdf"
-    "CONFIG+=log4cpp_null"
-  ];
-
-  env = {
-    POPPLER_INCLUDE = "${poppler.dev}/include/poppler/qt5";
-
-    POPPLER_LIB = "${poppler}/lib";
-
-    OPENJPEG_INCLUDE = "${openjpeg.dev}/include/${openjpeg.pname}-${lib.versions.majorMinor openjpeg.version}";
-
-    OPENJPEG_LIB = "${openjpeg}/lib";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp bin/engauge $out/bin/
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Engauge Digitizer is a tool for recovering graph data from an image file";
-    mainProgram = "engauge";
-    homepage = "https://markummitchell.github.io/engauge-digitizer";
-    license = with lib.licenses; [ gpl2Only ];
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.sheepforce ];
-  };
-}
diff --git a/pkgs/by-name/en/engauge-digitizer/package.nix b/pkgs/by-name/en/engauge-digitizer/package.nix
new file mode 100644
index 000000000000..e2a9ae520747
--- /dev/null
+++ b/pkgs/by-name/en/engauge-digitizer/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fftw,
+  libjpeg,
+  log4cpp,
+  openjpeg,
+  libpng12,
+  libsForQt5,
+  qt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "engauge-digitizer";
+  version = "12.2.2";
+
+  src = fetchFromGitHub {
+    owner = "akhuettel";
+    repo = "engauge-digitizer";
+    rev = "v${version}";
+    sha256 = "sha256-Wj9o3wWbtHsEi6LFH4xDpwVR9BwcWc472jJ/QFDQZvY=";
+  };
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qttools
+    libsForQt5.poppler
+    libpng12
+    openjpeg
+    openjpeg.dev
+    log4cpp
+    libjpeg
+    fftw
+  ];
+
+  qmakeFlags = [
+    "CONFIG+=jpeg2000"
+    "CONFIG+=pdf"
+    "CONFIG+=log4cpp_null"
+  ];
+
+  env = {
+    POPPLER_INCLUDE = "${libsForQt5.poppler.dev}/include/poppler/qt5";
+
+    POPPLER_LIB = "${libsForQt5.poppler}/lib";
+
+    OPENJPEG_INCLUDE = "${openjpeg.dev}/include/${openjpeg.pname}-${lib.versions.majorMinor openjpeg.version}";
+
+    OPENJPEG_LIB = "${openjpeg}/lib";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp bin/engauge $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Engauge Digitizer is a tool for recovering graph data from an image file";
+    mainProgram = "engauge";
+    homepage = "https://markummitchell.github.io/engauge-digitizer";
+    license = with lib.licenses; [ gpl2Only ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.sheepforce ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30cc67350b58..cb6a2921610a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2225,8 +2225,6 @@ with pkgs;
 
   dvtm-unstable = callPackage ../tools/misc/dvtm/unstable.nix { };
 
-  engauge-digitizer = libsForQt5.callPackage ../applications/science/math/engauge-digitizer { };
-
   rocmPackages = recurseIntoAttrs (callPackage ../development/rocm-modules { });
 
   tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
