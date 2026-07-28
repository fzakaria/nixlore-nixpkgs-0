From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] frama-c-gui: rename from ivette, 32.1 -> 33.0
Date: Tue, 28 Jul 2026 16:35:54 +0000
Message-ID: <546747.patch.d2f132db75ca@nixpkgs.nixlore.dev>
In-Reply-To: <546747@nixpkgs.nixlore.dev>
References: <546747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546747/commits/d2f132db75ca55fc2c55ba93704dac6cec1b96c5
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frama-c-gui/package.nix | 129 ++++++++++++++++++++++
 pkgs/by-name/iv/ivette/package.nix      | 137 ------------------------
 pkgs/top-level/aliases.nix              |   1 +
 3 files changed, 130 insertions(+), 137 deletions(-)
 create mode 100644 pkgs/by-name/fr/frama-c-gui/package.nix
 delete mode 100644 pkgs/by-name/iv/ivette/package.nix

diff --git a/pkgs/by-name/fr/frama-c-gui/package.nix b/pkgs/by-name/fr/frama-c-gui/package.nix
new file mode 100644
index 000000000000..aa4e6032e316
--- /dev/null
+++ b/pkgs/by-name/fr/frama-c-gui/package.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  stdenv,
+  fetchYarnDeps,
+  yarn,
+  fixup-yarn-lock,
+  yarnConfigHook,
+  nodejs_24,
+  electron,
+  frama-c,
+  makeWrapper,
+  makeBinaryWrapper,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "frama-c-gui";
+  inherit (frama-c) version slang src;
+
+  __structuredAttrs = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ivette";
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/ivette/yarn.lock";
+    hash = "sha256-fEwgsoJWQvzeDq3GTp0ngNu+oj1BogH1bwU5rMeRDjQ=";
+  };
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    nodejs_24
+    yarn
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    makeBinaryWrapper
+  ];
+
+  postPatch = ''
+    substituteInPlace src/frama-c/server.ts \
+      --replace-fail "command = 'frama-c'" \
+      "command = '${lib.getExe frama-c}'"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # From api.sh
+    ${lib.getExe frama-c} -server-tsc src
+
+    # Run configure.js and sandboxer.js
+    make pkg
+
+    # From src/dome/template/makefile:103
+    cp ./src/dome/template/react-virtualized.hacked.onScroll.js \
+      ./node_modules/react-virtualized/dist/es/WindowScroller/utils/onScroll.js
+
+    DOME=./src/dome DOME_ENV=app yarn --offline run build
+
+    # Workaround for Darwin
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    yarn --offline electron-builder --dir \
+      -c.electronDist=electron-dist \
+      -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p "$out/share/lib/frama-c-gui"
+    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/frama-c-gui"
+
+    install -Dm444 static/icon.png $out/share/icons/hicolor/512x512/apps/frama-c-gui.png
+
+    makeWrapper '${electron}/bin/electron' "$out/bin/frama-c-gui" \
+      --add-flags "$out/share/lib/frama-c-gui/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --add-flags "--no-sandbox" \
+      --inherit-argv0
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r dist/mac*/'Frama-C GUI.app' "$out/Applications/Frama-C GUI.app"
+    makeWrapper "$out/Applications/Frama-C GUI.app/Contents/MacOS/Frama-C GUI" "$out/bin/frama-c-gui"
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  desktopItems = lib.optional stdenv.hostPlatform.isLinux (makeDesktopItem {
+    name = "frama-c-gui";
+    exec = "frama-c-gui";
+    icon = "frama-c-gui";
+    desktopName = "Frama-C GUI";
+    genericName = "Frama-C's GUI";
+    comment = finalAttrs.meta.description;
+    categories = [ "Development" ];
+    startupWMClass = "Frama-C GUI";
+  });
+
+  meta = {
+    description = "Graphical User Interface for Frama-C";
+    longDescription = ''
+      Ivette is the Graphical User Interface (GUI) of Frama-C. It
+      enables exploring code, augmented with several navigation tools
+      and highlighting modes; it allows launching, parametrizing and
+      visualizing analyses; and it allows combining them seamlessly,
+      taking full advantage of the multi-paradigm approach.
+    '';
+    homepage = "https://www.frama-c.com/html/ivette.html";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [
+      luc65r
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "frama-c-gui";
+  };
+})
diff --git a/pkgs/by-name/iv/ivette/package.nix b/pkgs/by-name/iv/ivette/package.nix
deleted file mode 100644
index 7d9c528e1e0c..000000000000
--- a/pkgs/by-name/iv/ivette/package.nix
+++ /dev/null
@@ -1,137 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  fetchYarnDeps,
-  yarn,
-  fixup-yarn-lock,
-  yarnConfigHook,
-  nodejs_22,
-  electron,
-  frama-c,
-  makeWrapper,
-  makeBinaryWrapper,
-  makeDesktopItem,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ivette";
-  version = "32.1";
-  slang = "Germanium";
-
-  __structuredAttrs = true;
-
-  # Not fetchurl, because we need it unzipped before fetchYarnDeps
-  src = fetchzip {
-    url = "https://frama-c.com/download/frama-c-${finalAttrs.version}-${finalAttrs.slang}.tar.gz";
-    hash = "sha256-D+OJy/pcOqSSexqHVsyCSLSHcMg8zbjKDfmqBZ8xvbk=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/ivette";
-
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = "${finalAttrs.src}/ivette/yarn.lock";
-    hash = "sha256-1NRSTJkXZ1jvkB/7xI0+u4PmrEzKc3VVBdwM50PtznI=";
-  };
-
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    yarnConfigHook
-    nodejs_22
-    yarn
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    makeWrapper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    makeBinaryWrapper
-  ];
-
-  postPatch = ''
-    substituteInPlace src/frama-c/server.ts \
-      --replace-fail "command = 'frama-c'" \
-      "command = '${lib.getExe frama-c}'"
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    # From api.sh
-    ${lib.getExe frama-c} -server-tsc -server-tsc-out src
-
-    # Run configure.js and sandboxer.js
-    make pkg
-
-    # From src/dome/template/makefile:103
-    cp ./src/dome/template/react-virtualized.hacked.onScroll.js \
-      ./node_modules/react-virtualized/dist/es/WindowScroller/utils/onScroll.js
-
-    DOME=./src/dome DOME_ENV=app yarn --offline run build
-
-    # Workaround for Darwin
-    cp -r ${electron.dist} electron-dist
-    chmod -R u+w electron-dist
-
-    yarn --offline electron-builder --dir \
-      -c.electronDist=electron-dist \
-      -c.electronVersion=${electron.version}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    mkdir -p "$out/share/lib/ivette"
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/ivette"
-
-    install -Dm444 static/icon.png $out/share/icons/hicolor/512x512/apps/ivette.png
-
-    makeWrapper '${electron}/bin/electron' "$out/bin/ivette" \
-      --add-flags "$out/share/lib/ivette/resources/app.asar" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --add-flags "--no-sandbox" \
-      --inherit-argv0
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    cp -r dist/mac*/Ivette.app "$out/Applications/Ivette.app"
-    makeWrapper "$out/Applications/Ivette.app/Contents/MacOS/Ivette" "$out/bin/ivette"
-  ''
-  + ''
-    runHook postInstall
-  '';
-
-  desktopItems = lib.optional stdenv.hostPlatform.isLinux (makeDesktopItem {
-    name = "ivette";
-    exec = "ivette";
-    icon = "ivette";
-    desktopName = "Ivette";
-    genericName = "Frama-C's GUI";
-    comment = finalAttrs.meta.description;
-    categories = [ "Development" ];
-    startupWMClass = "Ivette";
-  });
-
-  meta = {
-    description = "Graphical User Interface for Frama-C";
-    longDescription = ''
-      Ivette is the Graphical User Interface (GUI) of Frama-C. It
-      enables exploring code, augmented with several navigation tools
-      and highlighting modes; it allows launching, parametrizing and
-      visualizing analyses; and it allows combining them seamlessly,
-      taking full advantage of the multi-paradigm approach.
-    '';
-    homepage = "https://www.frama-c.com/html/ivette.html";
-    license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [
-      luc65r
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "ivette";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5c5828c4a73f..b07817ebc9e7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1104,6 +1104,7 @@ mapAliases {
   itktcl = throw "'itktcl' has been renamed to/replaced by 'tclPackages.itktcl'"; # Converted to throw 2025-10-27
   itm-tools = throw "'itm-tools' has been removed because it was deprecated and archived upstream."; # Added 2026-01-15
   itpp = throw "itpp has been removed, as it was broken"; # Added 2025-08-25
+  ivette = warnAlias "'ivette' has been renamed to 'frama-c-gui'" frama-c-gui; # Added 2026-07-28
   jack_rack = throw "'jack_rack' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   jami-client = throw "'jami-client' has been renamed to/replaced by 'jami'"; # Converted to throw 2025-10-27
   jami-client-qt = throw "'jami-client-qt' has been renamed to/replaced by 'jami-client'"; # Converted to throw 2025-10-27
