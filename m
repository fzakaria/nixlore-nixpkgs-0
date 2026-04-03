From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: fixed for darwin
Date: Fri, 03 Apr 2026 05:46:40 +0000
Message-ID: <506214.patch.8e42b41932c8@nixpkgs.nixlore.dev>
In-Reply-To: <506214@nixpkgs.nixlore.dev>
References: <506214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506214/commits/8e42b41932c8e77a047049ebadefaff7ccccf2d4
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

brings to compilation, but seems to have very inconsistent startup
behavior, freqently crashes, but I don't know if this is shotcuts fault.
---
 pkgs/by-name/sh/shotcut/package.nix | 176 ++++++++++++++++------------
 1 file changed, 101 insertions(+), 75 deletions(-)

diff --git a/pkgs/by-name/sh/shotcut/package.nix b/pkgs/by-name/sh/shotcut/package.nix
index da37008fa74b..7f4dbc42e523 100644
--- a/pkgs/by-name/sh/shotcut/package.nix
+++ b/pkgs/by-name/sh/shotcut/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  makeWrapper,
   stdenv,
   replaceVars,
   SDL2,
@@ -18,91 +19,116 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "shotcut";
-  version = "26.2.26";
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    # Override mlt to disable the JACKRACK module. There's a header generation race
+    # that breaks parallel builds on Darwin. LADSPA plugins don't exist on macOS, regardless.
+    mlt =
+      if stdenv.hostPlatform.isDarwin then
+        qt6Packages.mlt.overrideAttrs (old: {
+          cmakeFlags = (old.cmakeFlags or [ ]) ++ [ "-DMOD_JACKRACK=OFF" ];
+        })
+      else
+        qt6Packages.mlt;
+  in
+  {
+    pname = "shotcut";
+    version = "26.2.26";
 
-  src = fetchFromGitHub {
-    owner = "mltframework";
-    repo = "shotcut";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-dOkk2LGFtuCvec8NGoSIjAXQsCZcnx2fB3h6KWFeHj4=";
-  };
+    src = fetchFromGitHub {
+      owner = "mltframework";
+      repo = "shotcut";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-dOkk2LGFtuCvec8NGoSIjAXQsCZcnx2fB3h6KWFeHj4=";
+    };
 
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    qt6.wrapQtAppsHook
-    wrapGAppsHook3
-  ];
+    nativeBuildInputs = [
+      pkg-config
+      cmake
+      makeWrapper
+      qt6.wrapQtAppsHook
+      wrapGAppsHook3
+    ];
 
-  buildInputs = [
-    SDL2
-    frei0r
-    ladspaPlugins
-    gettext
-    qt6Packages.mlt
-    fftw
-    qt6.qtbase
-    qt6.qttools
-    qt6.qtmultimedia
-    qt6.qtcharts
-    qt6.qtwayland
-    qt6.qtwebsockets
-  ];
+    buildInputs = [
+      SDL2
+      frei0r
+      ladspaPlugins
+      gettext
+      mlt
+      fftw
+      qt6.qtbase
+      qt6.qttools
+      qt6.qtmultimedia
+      qt6.qtcharts
+      qt6.qtwebsockets
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      qt6.qtwayland
+    ];
 
-  env.NIX_CFLAGS_COMPILE = "-DSHOTCUT_NOUPGRADE";
+    env.NIX_CFLAGS_COMPILE = "-DSHOTCUT_NOUPGRADE";
 
-  cmakeFlags = [ "-DSHOTCUT_VERSION=${finalAttrs.version}" ];
+    cmakeFlags = [ "-DSHOTCUT_VERSION=${finalAttrs.version}" ];
 
-  patches = [
-    (replaceVars ./fix-mlt-ffmpeg-path.patch {
-      inherit ffmpeg;
-      mlt = qt6Packages.mlt;
-    })
-  ];
+    patches = [
+      (replaceVars ./fix-mlt-ffmpeg-path.patch {
+        inherit ffmpeg mlt;
+      })
+    ];
 
-  dontWrapGApps = true;
+    # Prevent wrapGAppsHook from creating its own separate wrapper
+    dontWrapGApps = true;
 
-  qtWrapperArgs = [
-    "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
-    "--set LADSPA_PATH ${ladspaPlugins}/lib/ladspa"
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath ([ SDL2 ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ jack1 ])
-    }"
-  ];
+    postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications $out/bin
+      mv $out/Shotcut.app $out/Applications/Shotcut.app
+      ln -s $out/Applications/Shotcut.app/Contents/MacOS/Shotcut $out/bin/shotcut
+    '';
 
-  preFixup = ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
+    preFixup = ''
+      qtWrapperArgs+=(
+        "''${gappsWrapperArgs[@]}"
+        --set FREI0R_PATH ${frei0r}/lib/frei0r-1
+        --set LADSPA_PATH ${ladspaPlugins}/lib/ladspa
+      )
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      qtWrapperArgs+=(
+        --prefix LD_LIBRARY_PATH : ${
+          lib.makeLibraryPath ([ SDL2 ] ++ lib.optionals stdenv.hostPlatform.isLinux [ jack1 ])
+        }
+      )
+    '';
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir $out/Applications $out/bin
-    mv $out/Shotcut.app $out/Applications/Shotcut.app
-    ln -s $out/Applications/Shotcut.app/Contents/MacOS/Shotcut $out/bin/shotcut
-  '';
+    postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      wrapQtApp "$out/Applications/Shotcut.app/Contents/MacOS/Shotcut"
+    '';
 
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+    passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
-  meta = {
-    description = "Free, open source, cross-platform video editor";
-    longDescription = ''
-      An official binary for Shotcut, which includes all the
-      dependencies pinned to specific versions, is provided on
-      http://shotcut.org.
+    meta = {
+      description = "Free, open source, cross-platform video editor";
+      longDescription = ''
+        An official binary for Shotcut, which includes all the
+        dependencies pinned to specific versions, is provided on
+        http://shotcut.org.
 
-      If you encounter problems with this version, please contact the
-      nixpkgs maintainer(s). If you wish to report any bugs upstream,
-      please use the official build from shotcut.org instead.
-    '';
-    homepage = "https://shotcut.org";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      woffs
-      peti
-      nick-linux
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "shotcut";
-  };
-})
+        If you encounter problems with this version, please contact the
+        nixpkgs maintainer(s). If you wish to report any bugs upstream,
+        please use the official build from shotcut.org instead.
+      '';
+      homepage = "https://shotcut.org";
+      license = lib.licenses.gpl3Plus;
+      maintainers = with lib.maintainers; [
+        woffs
+        peti
+        nick-linux
+        philocalyst
+      ];
+      platforms = lib.platforms.unix;
+      mainProgram = "shotcut";
+    };
+  }
+)
