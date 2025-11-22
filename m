From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] drawio{,-headless}: move to by-name
Date: Sat, 22 Nov 2025 13:45:32 +0000
Message-ID: <464002.patch.fc486a1a0e5d@nixpkgs.nixlore.dev>
In-Reply-To: <464002@nixpkgs.nixlore.dev>
References: <464002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464002/commits/fc486a1a0e5dcd8c1cd4d95e9d99133014acf097
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/drawio/default.nix | 145 ------------------
 .../applications/graphics/drawio/headless.nix |  46 ------
 pkgs/by-name/dr/drawio-headless/package.nix   |  46 ++++++
 pkgs/by-name/dr/drawio/package.nix            | 145 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 5 files changed, 191 insertions(+), 196 deletions(-)
 delete mode 100644 pkgs/applications/graphics/drawio/default.nix
 delete mode 100644 pkgs/applications/graphics/drawio/headless.nix
 create mode 100644 pkgs/by-name/dr/drawio-headless/package.nix
 create mode 100644 pkgs/by-name/dr/drawio/package.nix

diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
deleted file mode 100644
index 974c5869b55c..000000000000
--- a/pkgs/applications/graphics/drawio/default.nix
+++ /dev/null
@@ -1,145 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  makeDesktopItem,
-  copyDesktopItems,
-  fixup-yarn-lock,
-  makeWrapper,
-  autoSignDarwinBinariesHook,
-  nodejs,
-  yarn,
-  electron,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "drawio";
-  version = "26.1.1";
-
-  src = fetchFromGitHub {
-    owner = "jgraph";
-    repo = "drawio-desktop";
-    rev = "v${version}";
-    fetchSubmodules = true;
-    hash = "sha256-h9APkOtH7s31r89hqqH12zYqkVMrR2ZxMyc+Zwq21+A=";
-  };
-
-  # `@electron/fuses` tries to run `codesign` and fails. Disable and use autoSignDarwinBinariesHook instead
-  postPatch = ''
-    sed -i -e 's/resetAdHocDarwinSignature:.*/resetAdHocDarwinSignature: false,/' build/fuses.cjs
-  '';
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = src + "/yarn.lock";
-    hash = "sha256-kmA0z/vmWH+yD2OQ6VVSE0yPxInTAGjjG+QfcoZHlQ0=";
-  };
-
-  nativeBuildInputs = [
-    fixup-yarn-lock
-    makeWrapper
-    nodejs
-    yarn
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    copyDesktopItems
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    autoSignDarwinBinariesHook
-  ];
-
-  ELECTRON_SKIP_BINARY_DOWNLOAD = true;
-
-  configurePhase = ''
-    runHook preConfigure
-
-    export HOME="$TMPDIR"
-    yarn config --offline set yarn-offline-mirror "$offlineCache"
-    fixup-yarn-lock yarn.lock
-    # Ensure that the node_modules folder is created by yarn install.
-    # See https://github.com/yarnpkg/yarn/issues/5500#issuecomment-1221456246
-    echo "nodeLinker: node-modules" > .yarnrc.yml
-    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
-    patchShebangs node_modules/
-
-    runHook postConfigure
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    cp -R ${electron.dist}/Electron.app Electron.app
-    chmod -R u+w Electron.app
-    export CSC_IDENTITY_AUTO_DISCOVERY=false
-    sed -i "/afterSign/d" electron-builder-linux-mac.json
-  ''
-  + ''
-    yarn --offline run electron-builder --dir \
-      ${lib.optionalString stdenv.hostPlatform.isDarwin "--config electron-builder-linux-mac.json"} \
-      -c.electronDist=${if stdenv.hostPlatform.isDarwin then "." else electron.dist} \
-      -c.electronVersion=${electron.version}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/{Applications,bin}
-    mv dist/mac*/draw.io.app $out/Applications
-
-    # Symlinking `draw.io` doesn't work; seems to look for files in the wrong place.
-    makeWrapper $out/Applications/draw.io.app/Contents/MacOS/draw.io $out/bin/drawio
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    mkdir -p "$out/share/lib/drawio"
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/drawio"
-
-    install -Dm644 build/icon.svg "$out/share/icons/hicolor/scalable/apps/drawio.svg"
-
-    makeWrapper '${electron}/bin/electron' "$out/bin/drawio" \
-      --add-flags "$out/share/lib/drawio/resources/app.asar" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --inherit-argv0
-  ''
-  + ''
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "drawio";
-      exec = "drawio %U";
-      icon = "drawio";
-      desktopName = "drawio";
-      comment = "draw.io desktop";
-      mimeTypes = [
-        "application/vnd.jgraph.mxfile"
-        "application/vnd.visio"
-      ];
-      categories = [ "Graphics" ];
-      startupWMClass = "draw.io";
-    })
-  ];
-
-  meta = {
-    description = "Desktop version of draw.io for creating diagrams";
-    homepage = "https://about.draw.io/";
-    license = with lib.licenses; [
-      # The LICENSE file of https://github.com/jgraph/drawio claims Apache License Version 2.0 again since https://github.com/jgraph/drawio/commit/5b2e73471e4fea83d681f0cec5d1aaf7c3884996
-      asl20
-      # But the README says:
-      # The minified code authored by us in this repo is licensed under an Apache v2 license, but the sources to build those files are not in this repo. This is not an open source project.
-      unfreeRedistributable
-    ];
-    changelog = "https://github.com/jgraph/drawio-desktop/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ darkonion0 ];
-    platforms = lib.platforms.darwin ++ lib.platforms.linux;
-    mainProgram = "drawio";
-  };
-}
diff --git a/pkgs/applications/graphics/drawio/headless.nix b/pkgs/applications/graphics/drawio/headless.nix
deleted file mode 100644
index 42dac38fe048..000000000000
--- a/pkgs/applications/graphics/drawio/headless.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  writeTextFile,
-  runtimeShell,
-  drawio,
-  xvfb-run,
-}:
-
-writeTextFile {
-  name = "${drawio.pname}-headless-${drawio.version}";
-
-  executable = true;
-  destination = "/bin/drawio";
-  text = ''
-    #!${runtimeShell}
-
-    # Electron really wants a configuration directory to not die with:
-    # "Error: Failed to get 'appData' path"
-    # so we give it some temp dir as XDG_CONFIG_HOME
-    tmpdir=$(mktemp -d)
-
-    function cleanup {
-      rm -rf "$tmpdir"
-    }
-    trap cleanup EXIT
-
-    # Drawio needs to run in a virtual X session, because Electron
-    # refuses to work and dies with an unhelpful error message otherwise:
-    # "The futex facility returned an unexpected error code."
-    XDG_CONFIG_HOME="$tmpdir" ${xvfb-run}/bin/xvfb-run --auto-display ${drawio}/bin/drawio $@
-  '';
-
-  meta = with lib; {
-    description = "xvfb wrapper around drawio";
-    longDescription = ''
-      A wrapper around drawio (draw.io) for running in headless environments.
-      Runs drawio under xvfb-run, with configuration going to a temporary
-      directory.
-    '';
-    maintainers = with maintainers; [
-      qyliss
-      tfc
-    ];
-    mainProgram = "drawio";
-  };
-}
diff --git a/pkgs/by-name/dr/drawio-headless/package.nix b/pkgs/by-name/dr/drawio-headless/package.nix
new file mode 100644
index 000000000000..42dac38fe048
--- /dev/null
+++ b/pkgs/by-name/dr/drawio-headless/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  writeTextFile,
+  runtimeShell,
+  drawio,
+  xvfb-run,
+}:
+
+writeTextFile {
+  name = "${drawio.pname}-headless-${drawio.version}";
+
+  executable = true;
+  destination = "/bin/drawio";
+  text = ''
+    #!${runtimeShell}
+
+    # Electron really wants a configuration directory to not die with:
+    # "Error: Failed to get 'appData' path"
+    # so we give it some temp dir as XDG_CONFIG_HOME
+    tmpdir=$(mktemp -d)
+
+    function cleanup {
+      rm -rf "$tmpdir"
+    }
+    trap cleanup EXIT
+
+    # Drawio needs to run in a virtual X session, because Electron
+    # refuses to work and dies with an unhelpful error message otherwise:
+    # "The futex facility returned an unexpected error code."
+    XDG_CONFIG_HOME="$tmpdir" ${xvfb-run}/bin/xvfb-run --auto-display ${drawio}/bin/drawio $@
+  '';
+
+  meta = with lib; {
+    description = "xvfb wrapper around drawio";
+    longDescription = ''
+      A wrapper around drawio (draw.io) for running in headless environments.
+      Runs drawio under xvfb-run, with configuration going to a temporary
+      directory.
+    '';
+    maintainers = with maintainers; [
+      qyliss
+      tfc
+    ];
+    mainProgram = "drawio";
+  };
+}
diff --git a/pkgs/by-name/dr/drawio/package.nix b/pkgs/by-name/dr/drawio/package.nix
new file mode 100644
index 000000000000..5392c4df04be
--- /dev/null
+++ b/pkgs/by-name/dr/drawio/package.nix
@@ -0,0 +1,145 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  makeDesktopItem,
+  copyDesktopItems,
+  fixup-yarn-lock,
+  makeWrapper,
+  darwin,
+  nodejs,
+  yarn,
+  electron,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "drawio";
+  version = "26.1.1";
+
+  src = fetchFromGitHub {
+    owner = "jgraph";
+    repo = "drawio-desktop";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-h9APkOtH7s31r89hqqH12zYqkVMrR2ZxMyc+Zwq21+A=";
+  };
+
+  # `@electron/fuses` tries to run `codesign` and fails. Disable and use autoSignDarwinBinariesHook instead
+  postPatch = ''
+    sed -i -e 's/resetAdHocDarwinSignature:.*/resetAdHocDarwinSignature: false,/' build/fuses.cjs
+  '';
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-kmA0z/vmWH+yD2OQ6VVSE0yPxInTAGjjG+QfcoZHlQ0=";
+  };
+
+  nativeBuildInputs = [
+    fixup-yarn-lock
+    makeWrapper
+    nodejs
+    yarn
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
+  ];
+
+  ELECTRON_SKIP_BINARY_DOWNLOAD = true;
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME="$TMPDIR"
+    yarn config --offline set yarn-offline-mirror "$offlineCache"
+    fixup-yarn-lock yarn.lock
+    # Ensure that the node_modules folder is created by yarn install.
+    # See https://github.com/yarnpkg/yarn/issues/5500#issuecomment-1221456246
+    echo "nodeLinker: node-modules" > .yarnrc.yml
+    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
+    patchShebangs node_modules/
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cp -R ${electron.dist}/Electron.app Electron.app
+    chmod -R u+w Electron.app
+    export CSC_IDENTITY_AUTO_DISCOVERY=false
+    sed -i "/afterSign/d" electron-builder-linux-mac.json
+  ''
+  + ''
+    yarn --offline run electron-builder --dir \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "--config electron-builder-linux-mac.json"} \
+      -c.electronDist=${if stdenv.hostPlatform.isDarwin then "." else electron.dist} \
+      -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,bin}
+    mv dist/mac*/draw.io.app $out/Applications
+
+    # Symlinking `draw.io` doesn't work; seems to look for files in the wrong place.
+    makeWrapper $out/Applications/draw.io.app/Contents/MacOS/draw.io $out/bin/drawio
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    mkdir -p "$out/share/lib/drawio"
+    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/drawio"
+
+    install -Dm644 build/icon.svg "$out/share/icons/hicolor/scalable/apps/drawio.svg"
+
+    makeWrapper '${electron}/bin/electron' "$out/bin/drawio" \
+      --add-flags "$out/share/lib/drawio/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --inherit-argv0
+  ''
+  + ''
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "drawio";
+      exec = "drawio %U";
+      icon = "drawio";
+      desktopName = "drawio";
+      comment = "draw.io desktop";
+      mimeTypes = [
+        "application/vnd.jgraph.mxfile"
+        "application/vnd.visio"
+      ];
+      categories = [ "Graphics" ];
+      startupWMClass = "draw.io";
+    })
+  ];
+
+  meta = {
+    description = "Desktop version of draw.io for creating diagrams";
+    homepage = "https://about.draw.io/";
+    license = with lib.licenses; [
+      # The LICENSE file of https://github.com/jgraph/drawio claims Apache License Version 2.0 again since https://github.com/jgraph/drawio/commit/5b2e73471e4fea83d681f0cec5d1aaf7c3884996
+      asl20
+      # But the README says:
+      # The minified code authored by us in this repo is licensed under an Apache v2 license, but the sources to build those files are not in this repo. This is not an open source project.
+      unfreeRedistributable
+    ];
+    changelog = "https://github.com/jgraph/drawio-desktop/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [ darkonion0 ];
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    mainProgram = "drawio";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 340d09c5a2d5..a2b77c96f1f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10802,11 +10802,6 @@ with pkgs;
   docker-compose = callPackage ../applications/virtualization/docker/compose.nix { };
   docker-sbom = callPackage ../applications/virtualization/docker/sbom.nix { };
 
-  drawio = callPackage ../applications/graphics/drawio {
-    inherit (darwin) autoSignDarwinBinariesHook;
-  };
-  drawio-headless = callPackage ../applications/graphics/drawio/headless.nix { };
-
   drawpile-server-headless = drawpile.override {
     buildClient = false;
     buildServerGui = false;
