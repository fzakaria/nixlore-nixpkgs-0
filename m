From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gepetto-viewer: drop
Date: Tue, 24 Mar 2026 13:23:05 +0000
Message-ID: <503051.patch.58ee84eefab2@nixpkgs.nixlore.dev>
In-Reply-To: <503051@nixpkgs.nixlore.dev>
References: <503051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503051/commits/58ee84eefab2b6d8b777c90ed5be5a2d838d42f5
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gepetto-viewer/package.nix | 127 ---------------------
 pkgs/top-level/aliases.nix                 |   1 +
 pkgs/top-level/python-aliases.nix          |   1 +
 pkgs/top-level/python-packages.nix         |   2 -
 4 files changed, 2 insertions(+), 129 deletions(-)
 delete mode 100644 pkgs/by-name/ge/gepetto-viewer/package.nix

diff --git a/pkgs/by-name/ge/gepetto-viewer/package.nix b/pkgs/by-name/ge/gepetto-viewer/package.nix
deleted file mode 100644
index b664c78c236c..000000000000
--- a/pkgs/by-name/ge/gepetto-viewer/package.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{
-  boost,
-  cmake,
-  darwin,
-  doxygen,
-  fetchFromGitHub,
-  fontconfig,
-  lib,
-  jrl-cmakemodules,
-  libsForQt5,
-  makeWrapper,
-  openscenegraph,
-  osgqt,
-  pkg-config,
-  python3Packages,
-  qgv,
-  stdenv,
-  runCommand,
-}:
-let
-  gepetto-viewer = stdenv.mkDerivation (finalAttrs: {
-    pname = "gepetto-viewer";
-    version = "6.0.0";
-
-    src = fetchFromGitHub {
-      owner = "gepetto";
-      repo = "gepetto-viewer";
-      rev = "v${finalAttrs.version}";
-      hash = "sha256-nbA+JNogtlktkByUD2Urx3kJpe/8jgIjO59XXOAPpNs=";
-    };
-
-    cmakeFlags = [
-      (lib.cmakeBool "BUILD_PY_QCUSTOM_PLOT" (!stdenv.hostPlatform.isDarwin))
-      (lib.cmakeBool "BUILD_PY_QGV" (!stdenv.hostPlatform.isDarwin))
-    ];
-
-    outputs = [
-      "out"
-      "dev"
-      "bin"
-      "doc"
-    ];
-
-    buildInputs = [
-      python3Packages.boost
-      libsForQt5.qtbase
-    ];
-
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
-
-    propagatedBuildInputs = [
-      jrl-cmakemodules
-      openscenegraph
-      osgqt
-      qgv
-    ];
-
-    doCheck = true;
-
-    # wrapQtAppsHook uses isMachO, which fails to detect binaries without this
-    # ref. https://github.com/NixOS/nixpkgs/pull/138334
-    preFixup = lib.optionalString stdenv.hostPlatform.isDarwin "export LC_ALL=C";
-
-    postFixup = ''
-      # CMake is not aware exports are in $dev
-      substituteInPlace $dev/lib/cmake/gepetto-viewer/gepetto-viewerConfig.cmake --replace-fail \
-        "$out/lib/cmake" \
-        "$dev/lib/cmake"
-
-      # wrapQtAppsHook does only wrap stuff in $out, we want $bin
-      echo wrapping $bin/bin/gepetto-gui
-      wrapQtApp $bin/bin/gepetto-gui
-    '';
-
-    # Fontconfig error: Cannot load default config file: No such file: (null)
-    env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
-
-    # Fontconfig error: No writable cache directories
-    preBuild = "export XDG_CACHE_HOME=$(mktemp -d)";
-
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
-
-    meta = {
-      description = "Graphical Interface for Pinocchio and HPP";
-      homepage = "https://github.com/gepetto/gepetto-viewer";
-      license = lib.licenses.lgpl3Only;
-      maintainers = [ lib.maintainers.nim65s ];
-      mainProgram = "gepetto-gui";
-      platforms = lib.platforms.unix;
-      broken = true; # TODO @nim65s
-    };
-  });
-in
-gepetto-viewer
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 218ca79c5952..7b96af6fea29 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -944,6 +944,7 @@ mapAliases {
   gencfsm = throw "'gnecfsm' has been removed as it depends on encfs, which depends on the deprecated fuse2"; # Added 2026-05-05
   gensgs = throw "gensgs has been removed as it was unmaintained, abandoned upstream since 2009 and relied on gtk2"; # Added 2025-10-29
   geos_3_9 = throw "geos_3_9 has been removed from nixpkgs. Please use a more recent 'geos' instead."; # Added 2025-09-21
+  gepetto-viewer = throw "'gepetto-viewer' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   gepetto-viewer-corba = throw "'gepetto-viewer-corba' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   gfie = throw "'gfie' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   gfn-electron = throw "gfn-electron has been removed from Nixpkgs as it's abandoned upstream"; # Added 2025-11-05
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c2d715adcb3b..5be8349cf858 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -280,6 +280,7 @@ mapAliases {
   garminconnect-ha = throw "'garminconnect-ha' has been renamed to/replaced by 'garminconnect'"; # Converted to throw 2025-10-29
   GeoIP = throw "'GeoIP' has been renamed to/replaced by 'geoip'"; # Converted to throw 2025-10-29
   gepetto-gui = throw "'gepetto-gui' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
+  gepetto-viewer = throw "'gepetto-viewer' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   gepetto-viewer-corba = throw "'gepetto-viewer-corba' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   ghidra-bridge = throw "'ghidra-bridge' has been removed as it was unmaintained upstream"; # Added 2026-04-05
   github3_py = throw "'github3_py' has been renamed to/replaced by 'github3-py'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83744094e74d..771826d30398 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6733,8 +6733,6 @@ self: super: with self; {
 
   gepa = callPackage ../development/python-modules/gepa { };
 
-  gepetto-viewer = toPythonModule (pkgs.gepetto-viewer.override { python3Packages = self; });
-
   gerbonara = callPackage ../development/python-modules/gerbonara { };
 
   get-video-properties = callPackage ../development/python-modules/get-video-properties { };
