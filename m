From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja-desktop: move to vikunja to sync with main package
Date: Thu, 17 Sep 2026 18:32:47 +0000
Message-ID: <564311.patch.84bfd7a005c1@nixpkgs.nixlore.dev>
In-Reply-To: <564311@nixpkgs.nixlore.dev>
References: <564311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564311/commits/84bfd7a005c1c349369ace90948aacdf92cf6cbf
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vikunja-desktop/package.nix | 156 +-------------------
 pkgs/by-name/vi/vikunja/desktop.nix         | 146 ++++++++++++++++++
 pkgs/by-name/vi/vikunja/package.nix         |  12 +-
 3 files changed, 157 insertions(+), 157 deletions(-)
 create mode 100644 pkgs/by-name/vi/vikunja/desktop.nix

diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
index 7f65d32d4053..3e5a73e4eb39 100644
--- a/pkgs/by-name/vi/vikunja-desktop/package.nix
+++ b/pkgs/by-name/vi/vikunja-desktop/package.nix
@@ -1,155 +1 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  makeDesktopItem,
-  copyDesktopItems,
-  darwin,
-  pnpm_10,
-  pnpmConfigHook,
-  nodejs,
-  perl,
-  electron,
-  nix-update-script,
-  fetchFromGitHub,
-  fetchPnpmDeps,
-  vikunja,
-}:
-
-let
-  executableName = "vikunja-desktop";
-  version = "2.6.0";
-  src = fetchFromGitHub {
-    owner = "go-vikunja";
-    repo = "vikunja";
-    rev = "v${version}";
-    hash = "sha256-Xh1ozUTOVqywk0i8xQWkG/bPRgPH9EABjRW8p4do1mE=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  name = "vikunja-desktop-${version}";
-  pname = finalAttrs.name;
-  inherit version src;
-
-  sourceRoot = "${finalAttrs.src.name}/desktop";
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      sourceRoot
-      ;
-    pnpm = pnpm_10;
-    fetcherVersion = 4;
-    hash = "sha256-RpME/0lU8i+D8erEkTfA0cXrEs8LRZvNdfU8e3X366Y=";
-  };
-
-  env = {
-    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    nodejs
-    perl
-    pnpm_10
-    pnpmConfigHook
-    vikunja.passthru.frontend
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ copyDesktopItems ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.autoSignDarwinBinariesHook
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    sed -i "s/\$${version}/${version}/g" package.json
-    sed -i "s/\"version\": \".*\"/\"version\": \"${version}\"/" package.json
-    cp -r '${vikunja.passthru.frontend}' frontend
-    chmod -R u+w frontend
-
-    # Replicates step 2 of upstream's desktop/build.js: the desktop CSP is
-    # script-src 'self', which blocks the inline window.API_URL script in index.html.
-    perl -0pi -e 's|<script>(?:(?!</script>).)*?window\.API_URL(?:(?!</script>).)*?</script>|<script src="/api-url.js"></script>|s' frontend/index.html
-    echo "window.API_URL = '''" > frontend/api-url.js
-
-    electronDist="${electron.dist}"
-    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-      electronDist="$(mktemp -d)"
-      cp -R "${electron.dist}/." "$electronDist"
-      chmod -R u+w "$electronDist"
-      export CSC_IDENTITY_AUTO_DISCOVERY=false
-    ''}
-    pnpm run pack \
-      -c.electronDist="$electronDist" \
-      -c.electronVersion="${electron.version}" \
-      ${lib.optionalString stdenv.hostPlatform.isDarwin "-c.mac.identity=null"}
-
-    runHook postBuild
-  '';
-
-  doCheck = false;
-
-  installPhase = ''
-    runHook preInstall
-
-    ${lib.optionalString stdenv.hostPlatform.isLinux ''
-      mkdir -p "$out/share/lib/vikunja-desktop"
-      cp -r ./dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/vikunja-desktop"
-      cp -r ./node_modules "$out/share/lib/vikunja-desktop/resources"
-
-      install -Dm644 "build/icon.png" "$out/share/icons/hicolor/256x256/apps/vikunja-desktop.png"
-
-      # use makeShellWrapper (instead of the makeBinaryWrapper provided by wrapGAppsHook3) for proper shell variable expansion
-      # see https://github.com/NixOS/nixpkgs/issues/172583
-      makeShellWrapper "${lib.getExe electron}" "$out/bin/vikunja-desktop" \
-        --add-flags "$out/share/lib/vikunja-desktop/resources/app.asar" \
-        "''${gappsWrapperArgs[@]}" \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=UseOzonePlatform,WaylandWindowDecorations,WebRTCPipeWireCapturer}}" \
-        --set-default ELECTRON_IS_DEV 0 \
-        --inherit-argv0
-    ''}
-
-    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p "$out/Applications" "$out/bin"
-      mv ./dist/mac*/*.app "$out/Applications"
-      makeWrapper \
-        "$out/Applications/Vikunja Desktop.app/Contents/MacOS/Vikunja Desktop" \
-        "$out/bin/vikunja-desktop"
-    ''}
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "vikunja-desktop";
-      exec = "${executableName} %U";
-      icon = "vikunja-desktop";
-      terminal = false;
-      desktopName = "Vikunja Desktop";
-      genericName = "To-Do list app";
-      comment = finalAttrs.meta.description;
-      categories = [
-        "ProjectManagement"
-        "Office"
-      ];
-      mimeTypes = [
-        "x-scheme-handler/vikunja-desktop"
-      ];
-    })
-  ];
-
-  meta = {
-    description = "Desktop App of the Vikunja to-do list app";
-    homepage = "https://vikunja.io/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ kolaente ];
-    mainProgram = "vikunja-desktop";
-    inherit (electron.meta) platforms;
-  };
-})
+{ vikunja }: vikunja.passthru.desktop
diff --git a/pkgs/by-name/vi/vikunja/desktop.nix b/pkgs/by-name/vi/vikunja/desktop.nix
new file mode 100644
index 000000000000..62b6fea4c694
--- /dev/null
+++ b/pkgs/by-name/vi/vikunja/desktop.nix
@@ -0,0 +1,146 @@
+{
+  frontend,
+  meta,
+  src,
+  version,
+
+  lib,
+  stdenv,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  darwin,
+  pnpm_10,
+  pnpmConfigHook,
+  nodejs,
+  perl,
+  electron,
+  nix-update-script,
+  fetchPnpmDeps,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "vikunja-desktop-${version}";
+  pname = finalAttrs.name;
+  inherit version src;
+
+  sourceRoot = "${finalAttrs.src.name}/desktop";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    pnpm = pnpm_10;
+    fetcherVersion = 4;
+    hash = "sha256-RpME/0lU8i+D8erEkTfA0cXrEs8LRZvNdfU8e3X366Y=";
+  };
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    perl
+    pnpm_10
+    pnpmConfigHook
+    frontend
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ copyDesktopItems ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    sed -i "s/\$${version}/${version}/g" package.json
+    sed -i "s/\"version\": \".*\"/\"version\": \"${version}\"/" package.json
+    cp -r '${frontend}' frontend
+    chmod -R u+w frontend
+
+    # Replicates step 2 of upstream's desktop/build.js: the desktop CSP is
+    # script-src 'self', which blocks the inline window.API_URL script in index.html.
+    perl -0pi -e 's|<script>(?:(?!</script>).)*?window\.API_URL(?:(?!</script>).)*?</script>|<script src="/api-url.js"></script>|s' frontend/index.html
+    echo "window.API_URL = '''" > frontend/api-url.js
+
+    electronDist="${electron.dist}"
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      electronDist="$(mktemp -d)"
+      cp -R "${electron.dist}/." "$electronDist"
+      chmod -R u+w "$electronDist"
+      export CSC_IDENTITY_AUTO_DISCOVERY=false
+    ''}
+    pnpm run pack \
+      -c.electronDist="$electronDist" \
+      -c.electronVersion="${electron.version}" \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "-c.mac.identity=null"}
+
+    runHook postBuild
+  '';
+
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      mkdir -p "$out/share/lib/vikunja-desktop"
+      cp -r ./dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/vikunja-desktop"
+      cp -r ./node_modules "$out/share/lib/vikunja-desktop/resources"
+
+      install -Dm644 "build/icon.png" "$out/share/icons/hicolor/256x256/apps/vikunja-desktop.png"
+
+      # use makeShellWrapper (instead of the makeBinaryWrapper provided by wrapGAppsHook3) for proper shell variable expansion
+      # see https://github.com/NixOS/nixpkgs/issues/172583
+      makeShellWrapper "${lib.getExe electron}" "$out/bin/vikunja-desktop" \
+        --add-flags "$out/share/lib/vikunja-desktop/resources/app.asar" \
+        "''${gappsWrapperArgs[@]}" \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=UseOzonePlatform,WaylandWindowDecorations,WebRTCPipeWireCapturer}}" \
+        --set-default ELECTRON_IS_DEV 0 \
+        --inherit-argv0
+    ''}
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p "$out/Applications" "$out/bin"
+      mv ./dist/mac*/*.app "$out/Applications"
+      makeWrapper \
+        "$out/Applications/Vikunja Desktop.app/Contents/MacOS/Vikunja Desktop" \
+        "$out/bin/vikunja-desktop"
+    ''}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "vikunja-desktop";
+      exec = "vikunja-desktop %U";
+      icon = "vikunja-desktop";
+      terminal = false;
+      desktopName = "Vikunja Desktop";
+      genericName = "To-Do list app";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "ProjectManagement"
+        "Office"
+      ];
+      mimeTypes = [
+        "x-scheme-handler/vikunja-desktop"
+      ];
+    })
+  ];
+
+  meta = meta // {
+    description = "Desktop App of the Vikunja to-do list app";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "vikunja-desktop";
+    inherit (electron.meta) platforms;
+  };
+})
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 2d838dd52a0a..f0af079df81b 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -104,8 +104,14 @@ buildGoModule (finalAttrs: {
   '';
 
   passthru = {
-    # used by vikunja-desktop
-    inherit (finalAttrs) frontend;
+    desktop = callPackage ./desktop.nix {
+      inherit (finalAttrs)
+        src
+        version
+        meta
+        frontend
+        ;
+    };
 
     tests.vikunja = nixosTests.vikunja;
 
@@ -115,6 +121,8 @@ buildGoModule (finalAttrs: {
         "frontend"
         "--subpackage"
         "veans"
+        "--subpackage"
+        "desktop"
       ];
     };
   };
