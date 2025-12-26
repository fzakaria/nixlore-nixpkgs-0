From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] pear-desktop: rename from youtube-music
Date: Fri, 26 Dec 2025 18:41:13 +0000
Message-ID: <474396.patch.e40c37824603@nixpkgs.nixlore.dev>
In-Reply-To: <474396@nixpkgs.nixlore.dev>
References: <474396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474396/commits/e40c3782460343d82d4a60ca4a9bf398d679eb18
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/pear-desktop/default.nix            | 128 ++++++++++++++++++
 .../fix-mpris-desktop-entry.patch             |  13 ++
 .../audio/youtube-music/default.nix           | 128 ------------------
 .../fix-mpris-desktop-entry.patch             |  13 --
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   4 +-
 6 files changed, 144 insertions(+), 143 deletions(-)
 create mode 100644 pkgs/applications/audio/pear-desktop/default.nix
 create mode 100644 pkgs/applications/audio/pear-desktop/fix-mpris-desktop-entry.patch
 delete mode 100644 pkgs/applications/audio/youtube-music/default.nix
 delete mode 100644 pkgs/applications/audio/youtube-music/fix-mpris-desktop-entry.patch

diff --git a/pkgs/applications/audio/pear-desktop/default.nix b/pkgs/applications/audio/pear-desktop/default.nix
new file mode 100644
index 000000000000..347ac7a1b02d
--- /dev/null
+++ b/pkgs/applications/audio/pear-desktop/default.nix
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
diff --git a/pkgs/applications/audio/pear-desktop/fix-mpris-desktop-entry.patch b/pkgs/applications/audio/pear-desktop/fix-mpris-desktop-entry.patch
new file mode 100644
index 000000000000..acbd952069eb
--- /dev/null
+++ b/pkgs/applications/audio/pear-desktop/fix-mpris-desktop-entry.patch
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
diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
deleted file mode 100644
index a50a0b6c665b..000000000000
--- a/pkgs/applications/audio/youtube-music/default.nix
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
-  pname = "youtube-music";
-  version = "3.11.0";
-
-  src = fetchFromGitHub {
-    owner = "th-ch";
-    repo = "youtube-music";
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
-      exec = "youtube-music %u";
-      icon = "youtube-music";
-      desktopName = "YouTube Music";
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
-    ln -s "$out/Applications/YouTube Music.app/Contents/MacOS/YouTube Music" $out/bin/youtube-music
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    mkdir -p "$out/share/youtube-music"
-    cp -r pack/*-unpacked/{locales,resources{,.pak}} "$out/share/youtube-music"
-
-    pushd assets/generated/icons/png
-    for file in *.png; do
-      install -Dm0644 $file $out/share/icons/hicolor/''${file//.png}/apps/youtube-music.png
-    done
-    popd
-  ''
-  + ''
-
-    runHook postInstall
-  '';
-
-  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    makeWrapper ${electron}/bin/electron $out/bin/youtube-music \
-      --add-flags $out/share/youtube-music/resources/app.asar \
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
-    homepage = "https://th-ch.github.io/youtube-music/";
-    changelog = "https://github.com/th-ch/youtube-music/blob/master/changelog.md#${
-      lib.replaceStrings [ "." ] [ "" ] finalAttrs.src.tag
-    }";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      aacebedo
-      SuperSandro2000
-    ];
-    mainProgram = "youtube-music";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
-  };
-})
diff --git a/pkgs/applications/audio/youtube-music/fix-mpris-desktop-entry.patch b/pkgs/applications/audio/youtube-music/fix-mpris-desktop-entry.patch
deleted file mode 100644
index acbd952069eb..000000000000
--- a/pkgs/applications/audio/youtube-music/fix-mpris-desktop-entry.patch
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
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c89522cad954..be6ca0522108 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1755,6 +1755,7 @@ mapAliases {
   yaml-cpp_0_3 = throw "yaml-cpp_0_3 has been removed, as it was unused"; # Added 2025-09-16
   yamlpath = throw "'yamlpath' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   yeahwm = throw "'yeahwm' has been removed, as it was broken and unmaintained upstream."; # Added 2025-06-12
+  youtube-music = lib.warnOnInstantiate "'youtube-music' has been renamed to 'pear-desktop'" pear-desktop; # Added 2025-12-23
   yubikey-manager-qt = throw "'yubikey-manager-qt' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
   yubikey-personalization-gui = throw "'yubikey-personalization-gui' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
   zandronum-alpha = throw "'zandronum-alpha' has been removed as it was broken and the stable version has caught up"; # Added 2025-10-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c81b8be72489..99a831aafd51 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11637,6 +11637,8 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
+  pear-desktop = callPackage ../applications/audio/pear-desktop { };
+
   pianoteq = callPackage ../applications/audio/pianoteq { };
 
   pidginPackages = recurseIntoAttrs (
@@ -12468,8 +12470,6 @@ with pkgs;
 
   youtube-dl-light = with python3Packages; toPythonApplication youtube-dl-light;
 
-  youtube-music = callPackage ../applications/audio/youtube-music { };
-
   yt-dlp-light = yt-dlp.override {
     atomicparsleySupport = false;
     ffmpegSupport = false;
