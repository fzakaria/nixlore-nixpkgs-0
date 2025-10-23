From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gepetto-viewer: use finalPackage
Date: Thu, 23 Oct 2025 14:17:36 +0000
Message-ID: <454919.patch.35782b4304c1@nixpkgs.nixlore.dev>
In-Reply-To: <454919@nixpkgs.nixlore.dev>
References: <454919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454919/commits/35782b4304c10b0f55b320724e568f7ca2e319c5
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gepetto-viewer/package.nix | 185 ++++++++++-----------
 1 file changed, 91 insertions(+), 94 deletions(-)

diff --git a/pkgs/by-name/ge/gepetto-viewer/package.nix b/pkgs/by-name/ge/gepetto-viewer/package.nix
index 1cdb2f9834da..2aec1cd3b752 100644
--- a/pkgs/by-name/ge/gepetto-viewer/package.nix
+++ b/pkgs/by-name/ge/gepetto-viewer/package.nix
@@ -17,111 +17,108 @@
   stdenv,
   runCommand,
 }:
-let
-  gepetto-viewer = stdenv.mkDerivation (finalAttrs: {
-    pname = "gepetto-viewer";
-    version = "6.1.0";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gepetto-viewer";
+  version = "6.1.0";
 
-    src = fetchFromGitHub {
-      owner = "gepetto";
-      repo = "gepetto-viewer";
-      rev = "v${finalAttrs.version}";
-      hash = "sha256-wEwGRTNx9t/bQE8APLFvldwMkx4R/2eoIolAxkJR2dw=";
-    };
+  src = fetchFromGitHub {
+    owner = "gepetto";
+    repo = "gepetto-viewer";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-wEwGRTNx9t/bQE8APLFvldwMkx4R/2eoIolAxkJR2dw=";
+  };
 
-    cmakeFlags = [
-      (lib.cmakeBool "BUILD_PY_QCUSTOM_PLOT" (!stdenv.hostPlatform.isDarwin))
-      (lib.cmakeBool "BUILD_PY_QGV" (!stdenv.hostPlatform.isDarwin))
-    ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_PY_QCUSTOM_PLOT" (!stdenv.hostPlatform.isDarwin))
+    (lib.cmakeBool "BUILD_PY_QGV" (!stdenv.hostPlatform.isDarwin))
+  ];
 
-    outputs = [
-      "out"
-      "dev"
-      "bin"
-      "doc"
-    ];
+  outputs = [
+    "out"
+    "dev"
+    "bin"
+    "doc"
+  ];
 
-    buildInputs = [
-      python3Packages.boost
-      python3Packages.python-qt
-      libsForQt5.qtbase
-    ];
+  buildInputs = [
+    python3Packages.boost
+    python3Packages.python-qt
+    libsForQt5.qtbase
+  ];
 
-    nativeBuildInputs = [
-      cmake
-      doxygen
-      libsForQt5.wrapQtAppsHook
-      pkg-config
-      python3Packages.python
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      darwin.autoSignDarwinBinariesHook
-    ];
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    libsForQt5.wrapQtAppsHook
+    pkg-config
+    python3Packages.python
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    darwin.autoSignDarwinBinariesHook
+  ];
 
-    propagatedBuildInputs = [
-      jrl-cmakemodules
-      openscenegraph
-      osgqt
-      qgv
-    ];
+  propagatedBuildInputs = [
+    jrl-cmakemodules
+    openscenegraph
+    osgqt
+    qgv
+  ];
 
-    doCheck = true;
+  doCheck = true;
 
-    # wrapQtAppsHook uses isMachO, which fails to detect binaries without this
-    # ref. https://github.com/NixOS/nixpkgs/pull/138334
-    preFixup = lib.optionalString stdenv.hostPlatform.isDarwin "export LC_ALL=C";
+  # wrapQtAppsHook uses isMachO, which fails to detect binaries without this
+  # ref. https://github.com/NixOS/nixpkgs/pull/138334
+  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin "export LC_ALL=C";
 
-    postFixup = ''
-      # CMake is not aware exports are in $dev
-      substituteInPlace $dev/lib/cmake/gepetto-viewer/gepetto-viewerConfig.cmake --replace-fail \
-        "$out/lib/cmake" \
-        "$dev/lib/cmake"
+  postFixup = ''
+    # CMake is not aware exports are in $dev
+    substituteInPlace $dev/lib/cmake/gepetto-viewer/gepetto-viewerConfig.cmake --replace-fail \
+      "$out/lib/cmake" \
+      "$dev/lib/cmake"
 
-      # wrapQtAppsHook does only wrap stuff in $out, we want $bin
-      echo wrapping $bin/bin/gepetto-gui
-      wrapQtApp $bin/bin/gepetto-gui
-    '';
+    # wrapQtAppsHook does only wrap stuff in $out, we want $bin
+    echo wrapping $bin/bin/gepetto-gui
+    wrapQtApp $bin/bin/gepetto-gui
+  '';
 
-    # Fontconfig error: Cannot load default config file: No such file: (null)
-    env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
+  # Fontconfig error: Cannot load default config file: No such file: (null)
+  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
 
-    # Fontconfig error: No writable cache directories
-    preBuild = "export XDG_CACHE_HOME=$(mktemp -d)";
+  # Fontconfig error: No writable cache directories
+  preBuild = "export XDG_CACHE_HOME=$(mktemp -d)";
 
-    passthru.withPlugins =
-      plugins:
-      runCommand "gepetto-gui"
-        {
-          inherit (finalAttrs) version;
-          pname = "gepetto-gui";
-          meta = {
-            # can't just "inherit (gepetto-viewer) meta;" because:
-            # error: derivation '/nix/store/…-gepetto-gui.drv' does not have wanted outputs 'bin'
-            inherit (gepetto-viewer.meta)
-              description
-              homepage
-              license
-              maintainers
-              mainProgram
-              platforms
-              ;
-          };
-          nativeBuildInputs = [ makeWrapper ];
-          propagatedBuildInputs = plugins;
-        }
-        ''
-          makeWrapper ${lib.getExe gepetto-viewer} $out/bin/gepetto-gui \
-            --set GEPETTO_GUI_PLUGIN_DIRS ${lib.makeLibraryPath plugins}
-        '';
+  passthru.withPlugins =
+    plugins:
+    runCommand "gepetto-gui"
+      {
+        inherit (finalAttrs) version;
+        pname = "gepetto-gui";
+        meta = {
+          # can't just "inherit (gepetto-viewer) meta;" because:
+          # error: derivation '/nix/store/…-gepetto-gui.drv' does not have wanted outputs 'bin'
+          inherit (finalAttrs.finalPackage.meta)
+            description
+            homepage
+            license
+            maintainers
+            mainProgram
+            platforms
+            ;
+        };
+        nativeBuildInputs = [ makeWrapper ];
+        propagatedBuildInputs = plugins;
+      }
+      ''
+        makeWrapper ${lib.getExe finalAttrs.finalPackage} $out/bin/gepetto-gui \
+          --set GEPETTO_GUI_PLUGIN_DIRS ${lib.makeLibraryPath plugins}
+      '';
 
-    meta = {
-      description = "Graphical Interface for Pinocchio and HPP";
-      homepage = "https://github.com/gepetto/gepetto-viewer";
-      license = lib.licenses.lgpl3Only;
-      maintainers = [ lib.maintainers.nim65s ];
-      mainProgram = "gepetto-gui";
-      platforms = lib.platforms.unix;
-    };
-  });
-in
-gepetto-viewer
+  meta = {
+    description = "Graphical Interface for Pinocchio and HPP";
+    homepage = "https://github.com/gepetto/gepetto-viewer";
+    license = lib.licenses.lgpl3Only;
+    maintainers = [ lib.maintainers.nim65s ];
+    mainProgram = "gepetto-gui";
+    platforms = lib.platforms.unix;
+  };
+})
