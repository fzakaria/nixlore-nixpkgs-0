From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qucs-s: migrate to by-name
Date: Wed, 06 Aug 2025 15:14:19 +0000
Message-ID: <431478.patch.1e067588820e@nixpkgs.nixlore.dev>
In-Reply-To: <431478@nixpkgs.nixlore.dev>
References: <431478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431478/commits/1e067588820e654e921967d1eb5b67bf99af90dc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qucs-s: refactor package definitions
---
 .../science/electronics/qucs-s/default.nix    | 110 ------------------
 pkgs/by-name/qu/qucs-s/package.nix            | 109 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 109 insertions(+), 112 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/qucs-s/default.nix
 create mode 100644 pkgs/by-name/qu/qucs-s/package.nix

diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
deleted file mode 100644
index 0b3d5b738b9f..000000000000
--- a/pkgs/applications/science/electronics/qucs-s/default.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  flex,
-  bison,
-  qtbase,
-  qtcharts,
-  qttools,
-  qtsvg,
-  qtwayland,
-  wrapQtAppsHook,
-  libX11,
-  cmake,
-  gperf,
-  adms,
-  ngspice,
-  qucsator-rf,
-  kernels ? [
-    ngspice
-    qucsator-rf
-  ],
-}:
-
-stdenv.mkDerivation rec {
-  pname = "qucs-s";
-  version = "25.1.2";
-
-  src = fetchFromGitHub {
-    owner = "ra3xdh";
-    repo = "qucs_s";
-    rev = version;
-    hash = "sha256-+xPhHmuogNuolmMFcUAP2hMfJh1D+O4DrPkcuR6+mR8=";
-  };
-
-  postPatch = ''
-    # Workaround a CMake bug (we don't generally do distributable bundles in nixpkgs anyway):
-    #   warning: cannot resolve item '/usr/lib/libSystem.B.dylib'
-    #
-    #   possible problems:
-    #       need more directories?
-    #           need to use InstallRequiredSystemLibraries?
-    #               run in install tree instead of build tree?
-    for filename in \
-      qucs/CMakeLists.txt \
-      qucs-transcalc/CMakeLists.txt \
-      qucs-attenuator/CMakeLists.txt \
-      qucs-s-spar-viewer/CMakeLists.txt \
-      ; do
-      substituteInPlace "$filename" \
-        --replace-fail 'fixup_bundle(' 'message(\"nixpkgs will not fixup_bundle: \" '
-    done
-  '';
-
-  nativeBuildInputs = [
-    flex
-    bison
-    wrapQtAppsHook
-    cmake
-  ];
-  buildInputs = [
-    qtbase
-    qttools
-    qtcharts
-    qtsvg
-    gperf
-    adms
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qtwayland
-    libX11
-  ]
-  ++ kernels;
-
-  cmakeFlags = [
-    "-DWITH_QT6=ON"
-  ];
-
-  # Make custom kernels available from qucs-s
-  qtWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath kernels)
-  ];
-
-  QTDIR = qtbase.dev;
-
-  doInstallCheck = true;
-  installCheck = ''
-    $out/bin/qucs-s --version
-  '';
-
-  meta = with lib; {
-    description = "Spin-off of Qucs that allows custom simulation kernels";
-    longDescription = ''
-      Spin-off of Qucs that allows custom simulation kernels.
-      Default version is installed with ngspice.
-    '';
-    homepage = "https://ra3xdh.github.io/";
-    license = licenses.gpl2Plus;
-    mainProgram = "qucs-s";
-    maintainers = with maintainers; [
-      mazurel
-      kashw2
-      thomaslepoix
-    ];
-    platforms = with platforms; unix;
-  };
-}
diff --git a/pkgs/by-name/qu/qucs-s/package.nix b/pkgs/by-name/qu/qucs-s/package.nix
new file mode 100644
index 000000000000..8445b2081fe2
--- /dev/null
+++ b/pkgs/by-name/qu/qucs-s/package.nix
@@ -0,0 +1,109 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  flex,
+  bison,
+  libX11,
+  cmake,
+  gperf,
+  adms,
+  ngspice,
+  qucsator-rf,
+  qt6Packages,
+  kernels ? [
+    ngspice
+    qucsator-rf
+  ],
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qucs-s";
+  version = "25.1.2";
+
+  src = fetchFromGitHub {
+    owner = "ra3xdh";
+    repo = "qucs_s";
+    tag = finalAttrs.version;
+    hash = "sha256-+xPhHmuogNuolmMFcUAP2hMfJh1D+O4DrPkcuR6+mR8=";
+  };
+
+  postPatch = ''
+    # Workaround a CMake bug (we don't generally do distributable bundles in nixpkgs anyway):
+    #   warning: cannot resolve item '/usr/lib/libSystem.B.dylib'
+    #
+    #   possible problems:
+    #       need more directories?
+    #           need to use InstallRequiredSystemLibraries?
+    #               run in install tree instead of build tree?
+    for filename in \
+      qucs/CMakeLists.txt \
+      qucs-transcalc/CMakeLists.txt \
+      qucs-attenuator/CMakeLists.txt \
+      qucs-s-spar-viewer/CMakeLists.txt \
+      ; do
+      substituteInPlace "$filename" \
+        --replace-fail 'fixup_bundle(' 'message(\"nixpkgs will not fixup_bundle: \" '
+    done
+  '';
+
+  nativeBuildInputs = [
+    flex
+    bison
+    qt6Packages.wrapQtAppsHook
+    cmake
+  ];
+  buildInputs =
+    with qt6Packages;
+    [
+      qtbase
+      qttools
+      qtcharts
+      qtsvg
+    ]
+    ++ [
+      gperf
+      adms
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      qtwayland
+      libX11
+    ]
+    ++ kernels;
+
+  cmakeFlags = [
+    "-DWITH_QT6=ON"
+  ];
+
+  # Make custom kernels available from qucs-s
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath kernels)
+  ];
+
+  QTDIR = qt6Packages.qtbase.dev;
+
+  doInstallCheck = true;
+  installCheck = ''
+    $out/bin/qucs-s --version
+  '';
+
+  meta = {
+    description = "Spin-off of Qucs that allows custom simulation kernels";
+    longDescription = ''
+      Spin-off of Qucs that allows custom simulation kernels.
+      Default version is installed with ngspice.
+    '';
+    homepage = "https://ra3xdh.github.io/";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "qucs-s";
+    maintainers = with lib.maintainers; [
+      mazurel
+      kashw2
+      thomaslepoix
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb121c0af0a2..ea11671cc701 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15389,8 +15389,6 @@ with pkgs;
     qcsxcad = libsForQt5.qcsxcad;
   };
 
-  qucs-s = qt6Packages.callPackage ../applications/science/electronics/qucs-s { };
-
   xyce-parallel = callPackage ../by-name/xy/xyce/package.nix {
     withMPI = true;
     trilinos = trilinos-mpi;
