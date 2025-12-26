From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] pear-desktop: migrate to by-name
Date: Fri, 26 Dec 2025 18:41:19 +0000
Message-ID: <474396.patch.b2f7506edda5@nixpkgs.nixlore.dev>
In-Reply-To: <474396@nixpkgs.nixlore.dev>
References: <474396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474396/commits/b2f7506edda50e505c175b840b8e28cafa5df8aa
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/pear-desktop/default.nix            | 128 ------------------
 .../fix-mpris-desktop-entry.patch             |  13 --
 .../fix-mpris-desktop-entry.patch             |  13 ++
 pkgs/by-name/pe/pear-desktop/package.nix      | 128 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 141 insertions(+), 143 deletions(-)
 delete mode 100644 pkgs/applications/audio/pear-desktop/default.nix
 delete mode 100644 pkgs/applications/audio/pear-desktop/fix-mpris-desktop-entry.patch
 create mode 100644 pkgs/by-name/pe/pear-desktop/fix-mpris-desktop-entry.patch
 create mode 100644 pkgs/by-name/pe/pear-desktop/package.nix

diff --git a/pkgs/applications/audio/pear-desktop/default.nix b/pkgs/applications/audio/pear-desktop/default.nix
deleted file mode 100644
index 347ac7a1b02d..000000000000
--- a/pkgs/applications/audio/pear-desktop/default.nix
+++ /dev/null
@@ -1,128 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  electron,
-  python3,
-  copyDesktopItems,
-  nodejs,
-  pnpm_10,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  makeDesktopItem,
-  nix-update-script,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pear-desktop";
-  version = "3.11.0";
-
-  src = fetchFromGitHub {
-    owner = "pear-devs";
-    repo = "pear-desktop";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-M8YFpeauM55fpNyHSGQm8iZieV0oWqOieVThhglKKPE=";
-  };
-
-  patches = [
-    # MPRIS's DesktopEntry property needs to match the desktop entry basename
-    ./fix-mpris-desktop-entry.patch
-  ];
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    pnpm = pnpm_10;
-    fetcherVersion = 2;
-    hash = "sha256-xZQ8rnLGD0ZxxUUPLHmNJ6mA+lnUHCTBvtJTiIPxaZU=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    python3
-    nodejs
-    pnpmConfigHook
-    pnpm_10
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ copyDesktopItems ];
-
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
-
-  postBuild =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      cp -R ${electron.dist}/Electron.app Electron.app
-      chmod -R u+w Electron.app
-    ''
-    + ''
-      pnpm build
-      ./node_modules/.bin/electron-builder \
-        --dir \
-        -c.electronDist=${if stdenv.hostPlatform.isDarwin then "." else electron.dist} \
-        -c.electronVersion=${electron.version}
-    '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "com.github.th_ch.youtube_music";
-      exec = "pear-desktop %u";
-      icon = "pear-desktop";
-      desktopName = "Pear Desktop";
-      startupWMClass = "com.github.th_ch.youtube_music";
-      categories = [ "AudioVideo" ];
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/{Applications,bin}
-    mv pack/mac*/YouTube\ Music.app $out/Applications
-    ln -s "$out/Applications/YouTube Music.app/Contents/MacOS/YouTube Music" $out/bin/pear-desktop
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    mkdir -p "$out/share/pear-desktop"
-    cp -r pack/*-unpacked/{locales,resources{,.pak}} "$out/share/pear-desktop"
-
-    pushd assets/generated/icons/png
-    for file in *.png; do
-      install -Dm0644 $file $out/share/icons/hicolor/''${file//.png}/apps/pear-desktop.png
-    done
-    popd
-  ''
-  + ''
-
-    runHook postInstall
-  '';
-
-  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    makeWrapper ${electron}/bin/electron $out/bin/pear-desktop \
-      --add-flags $out/share/pear-desktop/resources/app.asar \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
-      --set-default ELECTRON_IS_DEV 0 \
-      --inherit-argv0
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Electron wrapper around YouTube Music";
-    homepage = "https://github.com/pear-devs/pear-desktop";
-    changelog = "https://github.com/pear-devs/pear-desktop/blob/master/changelog.md#${
-      lib.replaceStrings [ "." ] [ "" ] finalAttrs.src.tag
-    }";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      aacebedo
-      SuperSandro2000
-    ];
-    mainProgram = "pear-desktop";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
-  };
-})
diff --git a/pkgs/applications/audio/pear-desktop/fix-mpris-desktop-entry.patch b/pkgs/applications/audio/pear-desktop/fix-mpris-desktop-entry.patch
deleted file mode 100644
index acbd952069eb..000000000000
--- a/pkgs/applications/audio/pear-desktop/fix-mpris-desktop-entry.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/plugins/shortcuts/mpris.ts b/src/plugins/shortcuts/mpris.ts
-index 93cb40f9..ad0bede3 100644
---- a/src/plugins/shortcuts/mpris.ts
-+++ b/src/plugins/shortcuts/mpris.ts
-@@ -79,7 +79,7 @@ function setupMPRIS() {
-   instance.canQuit = false;
-   instance.canUsePlayerControls = true;
-   instance.supportedUriSchemes = ['http', 'https'];
--  instance.desktopEntry = 'youtube-music';
-+  instance.desktopEntry = 'com.github.th_ch.youtube_music';
-   return instance;
- }
- 
diff --git a/pkgs/by-name/pe/pear-desktop/fix-mpris-desktop-entry.patch b/pkgs/by-name/pe/pear-desktop/fix-mpris-desktop-entry.patch
new file mode 100644
index 000000000000..acbd952069eb
--- /dev/null
+++ b/pkgs/by-name/pe/pear-desktop/fix-mpris-desktop-entry.patch
@@ -0,0 +1,13 @@
+diff --git a/src/plugins/shortcuts/mpris.ts b/src/plugins/shortcuts/mpris.ts
+index 93cb40f9..ad0bede3 100644
+--- a/src/plugins/shortcuts/mpris.ts
++++ b/src/plugins/shortcuts/mpris.ts
+@@ -79,7 +79,7 @@ function setupMPRIS() {
+   instance.canQuit = false;
+   instance.canUsePlayerControls = true;
+   instance.supportedUriSchemes = ['http', 'https'];
+-  instance.desktopEntry = 'youtube-music';
++  instance.desktopEntry = 'com.github.th_ch.youtube_music';
+   return instance;
+ }
+ 
diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
new file mode 100644
index 000000000000..347ac7a1b02d
--- /dev/null
+++ b/pkgs/by-name/pe/pear-desktop/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  electron,
+  python3,
+  copyDesktopItems,
+  nodejs,
+  pnpm_10,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  makeDesktopItem,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pear-desktop";
+  version = "3.11.0";
+
+  src = fetchFromGitHub {
+    owner = "pear-devs";
+    repo = "pear-desktop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M8YFpeauM55fpNyHSGQm8iZieV0oWqOieVThhglKKPE=";
+  };
+
+  patches = [
+    # MPRIS's DesktopEntry property needs to match the desktop entry basename
+    ./fix-mpris-desktop-entry.patch
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 2;
+    hash = "sha256-xZQ8rnLGD0ZxxUUPLHmNJ6mA+lnUHCTBvtJTiIPxaZU=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    python3
+    nodejs
+    pnpmConfigHook
+    pnpm_10
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ copyDesktopItems ];
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+
+  postBuild =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      cp -R ${electron.dist}/Electron.app Electron.app
+      chmod -R u+w Electron.app
+    ''
+    + ''
+      pnpm build
+      ./node_modules/.bin/electron-builder \
+        --dir \
+        -c.electronDist=${if stdenv.hostPlatform.isDarwin then "." else electron.dist} \
+        -c.electronVersion=${electron.version}
+    '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "com.github.th_ch.youtube_music";
+      exec = "pear-desktop %u";
+      icon = "pear-desktop";
+      desktopName = "Pear Desktop";
+      startupWMClass = "com.github.th_ch.youtube_music";
+      categories = [ "AudioVideo" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,bin}
+    mv pack/mac*/YouTube\ Music.app $out/Applications
+    ln -s "$out/Applications/YouTube Music.app/Contents/MacOS/YouTube Music" $out/bin/pear-desktop
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    mkdir -p "$out/share/pear-desktop"
+    cp -r pack/*-unpacked/{locales,resources{,.pak}} "$out/share/pear-desktop"
+
+    pushd assets/generated/icons/png
+    for file in *.png; do
+      install -Dm0644 $file $out/share/icons/hicolor/''${file//.png}/apps/pear-desktop.png
+    done
+    popd
+  ''
+  + ''
+
+    runHook postInstall
+  '';
+
+  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    makeWrapper ${electron}/bin/electron $out/bin/pear-desktop \
+      --add-flags $out/share/pear-desktop/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Electron wrapper around YouTube Music";
+    homepage = "https://github.com/pear-devs/pear-desktop";
+    changelog = "https://github.com/pear-devs/pear-desktop/blob/master/changelog.md#${
+      lib.replaceStrings [ "." ] [ "" ] finalAttrs.src.tag
+    }";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      aacebedo
+      SuperSandro2000
+    ];
+    mainProgram = "pear-desktop";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99a831aafd51..63438bd9147e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11637,8 +11637,6 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  pear-desktop = callPackage ../applications/audio/pear-desktop { };
-
   pianoteq = callPackage ../applications/audio/pianoteq { };
 
   pidginPackages = recurseIntoAttrs (
