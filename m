From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pysolfc: update to 3.6.1
Date: Tue, 19 May 2026 00:03:07 +0000
Message-ID: <521767.patch.f7a3ccf95fd3@nixpkgs.nixlore.dev>
In-Reply-To: <521767@nixpkgs.nixlore.dev>
References: <521767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521767/commits/f7a3ccf95fd30f93f8af3538e352c3544b1cc3f3
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update PySolFC to 3.6.1, fetch the release from GitHub, and expose its secondary Python dependencies through passthru.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/py/pysolfc/Info.plist  |  36 ++++++
 pkgs/by-name/py/pysolfc/package.nix | 193 +++++++++++++++++++---------
 2 files changed, 166 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/py/pysolfc/Info.plist

diff --git a/pkgs/by-name/py/pysolfc/Info.plist b/pkgs/by-name/py/pysolfc/Info.plist
new file mode 100644
index 000000000000..19900ae330ce
--- /dev/null
+++ b/pkgs/by-name/py/pysolfc/Info.plist
@@ -0,0 +1,36 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+<plist version="1.0">
+<dict>
+  <key>CFBundleDevelopmentRegion</key>
+  <string>en_US</string>
+  <key>CFBundleDisplayName</key>
+  <string>PySolFC</string>
+  <key>CFBundleExecutable</key>
+  <string>pysolfc</string>
+  <key>CFBundleGetInfoString</key>
+  <string>PySol Fan Club Edition @VERSION@</string>
+  <key>CFBundleIconFile</key>
+  <string>PySol.icns</string>
+  <key>CFBundleIdentifier</key>
+  <string>net.sourceforge.pysolfc</string>
+  <key>CFBundleInfoDictionaryVersion</key>
+  <string>6.0</string>
+  <key>CFBundleName</key>
+  <string>PySolFC</string>
+  <key>CFBundlePackageType</key>
+  <string>APPL</string>
+  <key>CFBundleShortVersionString</key>
+  <string>@VERSION@</string>
+  <key>CFBundleVersion</key>
+  <string>@VERSION@</string>
+  <key>LSApplicationCategoryType</key>
+  <string>public.app-category.card-games</string>
+  <key>LSMinimumSystemVersion</key>
+  <string>10.13.0</string>
+  <key>NSHighResolutionCapable</key>
+  <true/>
+  <key>NSHumanReadableCopyright</key>
+  <string>Copyright (C) 1998-2003 Markus F.X.J. Oberhumer</string>
+</dict>
+</plist>
diff --git a/pkgs/by-name/py/pysolfc/package.nix b/pkgs/by-name/py/pysolfc/package.nix
index b332086df136..75ae6cce8a14 100644
--- a/pkgs/by-name/py/pysolfc/package.nix
+++ b/pkgs/by-name/py/pysolfc/package.nix
@@ -1,56 +1,36 @@
 {
   lib,
   stdenv,
-  fetchzip,
+  fetchFromGitHub,
   python3Packages,
   desktop-file-utils,
+  wrapGAppsHook3,
   freecell-solver,
   black-hole-solver,
-  _experimental-update-script-combinators,
   gitUpdater,
+  _experimental-update-script-combinators,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pysolfc";
-  version = "3.4.1";
-  format = "setuptools";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
-    hash = "sha256-jijrrWhj80n/XFKMFLptDZCsclIhdJHiTrX6CGjVju8=";
-  };
-
-  cardsets = stdenv.mkDerivation rec {
-    pname = "pysol-cardsets";
-    version = "3.1";
+  version = "3.6.1";
 
-    src = fetchzip {
-      url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-${version}.tar.bz2";
-      hash = "sha256-NyCnMlMZ6d5+IiyG4cVn/zlDlArLJSs0dIqZiD7Nv4M=";
-    };
+  __structuredAttrs = true;
+  strictDeps = true;
 
-    installPhase = ''
-      runHook preInstall
-      cp -r $src $out
-      runHook postInstall
-    '';
+  src = fetchFromGitHub {
+    owner = "shlomif";
+    repo = "PySolFC";
+    tag = "pysolfc-${finalAttrs.version}";
+    hash = "sha256-0cqsjnEU36IGfU5BVDl9ettyCJuR8h5MCBOHfUMH5FA=";
   };
 
-  music = stdenv.mkDerivation rec {
-    pname = "pysol-music";
-    version = "4.50";
-
-    src = fetchzip {
-      url = "mirror://sourceforge/pysolfc/pysol-music-${version}.tar.xz";
-      hash = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";
-    };
+  format = "setuptools";
 
-    installPhase = ''
-      runHook preInstall
-      cp -r $src $out
-      runHook postInstall
-    '';
-  };
+  nativeBuildInputs = [
+    desktop-file-utils
+    wrapGAppsHook3
+  ];
 
   propagatedBuildInputs = with python3Packages; [
     tkinter
@@ -60,8 +40,7 @@ python3Packages.buildPythonApplication rec {
     pysol-cards
     attrs
     pycotap
-    # optional :
-    pygame
+    pygame-ce
     freecell-solver
     black-hole-solver
     pillow
@@ -69,40 +48,128 @@ python3Packages.buildPythonApplication rec {
 
   patches = [ ./pysolfc-datadir.patch ];
 
-  nativeBuildInputs = [ desktop-file-utils ];
+  # wrapGAppsHook wraps every executable under $out/bin, including the hidden
+  # .pysolfc-wrapped script left by wrapPythonPrograms. Which produces a broken
+  # Mach-O wrapper chain on Darwin.
+  dontWrapGApps = stdenv.hostPlatform.isDarwin;
+
+  postPatch = ''
+    mv pysol.py pysol
+    substituteInPlace setup.py data/pysol.desktop \
+      --replace-fail "pysol.py" "pysol"
+  '';
+
+  # html/ is generated at release time (see upstream Makefile and macos-package.yml).
+  preBuild = ''
+    export PYTHONPATH="$PWD''${PYTHONPATH:+:}$PYTHONPATH"
+    (cd html-src && ${python3Packages.python}/bin/python3 ./gen-html.py)
+
+    cp -r html-src/images html-src/html
+    rm -rf data/html
+    mv html-src/html data
+  '';
 
   postInstall = ''
-    mkdir $out/share/PySolFC/cardsets
-    cp -r $cardsets/* $out/share/PySolFC/cardsets
-    cp -r $music/data/music $out/share/PySolFC
+    mkdir -p "$out/share/PySolFC/cardsets"
+    cp -r ${finalAttrs.passthru.cardsets}/* "$out/share/PySolFC/cardsets/"
+    cp -r ${finalAttrs.passthru.music}/data/music "$out/share/PySolFC/"
+
+    install -Dm644 "$src/data/pysol.desktop" "$out/share/applications/pysolfc.desktop"
+    substituteInPlace "$out/share/applications/pysolfc.desktop" \
+      --replace-fail "Exec=pysol" "Exec=pysolfc"
+
+    for size in 16 32 48 128 512; do
+      install -Dm644 "$out/share/PySolFC/images/icons/''${size}x''${size}/pysol.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/pysolfc.png"
+    done
+
+    mv "$out/bin/pysol" "$out/bin/pysolfc"
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    app="$out/Applications/PySolFC.app"
+    launcher="$out/bin/pysolfc"
+
+    mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
+    install -Dm644 ${./Info.plist} "$app/Contents/Info.plist"
+    substituteInPlace "$app/Contents/Info.plist" \
+      --replace-fail '@VERSION@' "${finalAttrs.version}"
+
+    cp "$src/data/PySol.icns" "$app/Contents/Resources/PySol.icns"
+
+    # One gapps wrap on the setuptools launcher only (not .pysolfc-wrapped).
+    wrapGApp "$launcher"
+    install -Dm755 "$launcher" "$app/Contents/MacOS/pysolfc"
+    ln -sfn "$app/Contents/MacOS/pysolfc" "$out/bin/pysolfc"
   '';
 
   # No tests in archive
   doCheck = false;
 
-  passthru.updateScript = _experimental-update-script-combinators.sequence (
-    # Needed in order to work around requirement that only one updater with features enabled is in sequence
-    map (updater: updater.command) [
-      (gitUpdater {
-        url = "https://github.com/shlomif/PySolFC.git";
-        rev-prefix = "pysolfc-";
-      })
-      (gitUpdater {
-        url = "https://github.com/shlomif/PySolFC-CardSets.git";
-        attrPath = "pysolfc.cardsets";
-      })
-      (gitUpdater {
-        url = "https://github.com/shlomif/pysol-music.git";
-        attrPath = "pysolfc.music";
-      })
-    ]
-  );
+  passthru = {
+    cardsets = stdenv.mkDerivation (cardsetsAttrs: {
+      pname = "pysol-cardsets";
+      version = "3.1";
+
+      src = fetchFromGitHub {
+        owner = "shlomif";
+        repo = "PySolFC-CardSets";
+        tag = cardsetsAttrs.version;
+        hash = "sha256-agbfeM19BCdbk73KZpvoRR0fCOSR7cpqlt7T1/MlM9g=";
+      };
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p "$out"
+        cp -r . "$out"
+        runHook postInstall
+      '';
+    });
+
+    music = stdenv.mkDerivation (musicAttrs: {
+      pname = "pysol-music";
+      version = "4.50";
+
+      src = fetchFromGitHub {
+        owner = "shlomif";
+        repo = "pysol-music";
+        tag = musicAttrs.version;
+        hash = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";
+      };
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p "$out"
+        cp -r . "$out"
+        runHook postInstall
+      '';
+    });
+
+    updateScript = _experimental-update-script-combinators.sequence (
+      map (updater: updater.command) [
+        (gitUpdater {
+          url = "https://github.com/shlomif/PySolFC.git";
+          rev-prefix = "pysolfc-";
+        })
+        (gitUpdater {
+          url = "https://github.com/shlomif/PySolFC-CardSets.git";
+          attrPath = "pysolfc.cardsets";
+        })
+        (gitUpdater {
+          url = "https://github.com/shlomif/pysol-music.git";
+          attrPath = "pysolfc.music";
+        })
+      ]
+    );
+  };
 
   meta = {
     description = "Collection of more than 1000 solitaire card games";
-    mainProgram = "pysol.py";
+    mainProgram = "pysolfc";
     homepage = "https://pysolfc.sourceforge.io";
-    license = lib.licenses.gpl3;
+    changelog = "https://github.com/shlomif/PySolFC/releases/tag/pysolfc-${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.all;
   };
-}
+})
