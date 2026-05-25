From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultrastar-play: update to 1.7.1-beta1
Date: Mon, 25 May 2026 15:06:35 +0000
Message-ID: <524056.patch.040925de0dd9@nixpkgs.nixlore.dev>
In-Reply-To: <524056@nixpkgs.nixlore.dev>
References: <524056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524056/commits/040925de0dd9457b7ceb18d66ecbea92e3b5e389
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh the latest upstream desktop release assets for Linux and macOS and adapt installation paths to the new archive layout.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/ul/ultrastar-play/package.nix | 167 +++++++++++++++++++++
 1 file changed, 167 insertions(+)
 create mode 100644 pkgs/by-name/ul/ultrastar-play/package.nix

diff --git a/pkgs/by-name/ul/ultrastar-play/package.nix b/pkgs/by-name/ul/ultrastar-play/package.nix
new file mode 100644
index 000000000000..f5ba42f8c05b
--- /dev/null
+++ b/pkgs/by-name/ul/ultrastar-play/package.nix
@@ -0,0 +1,167 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  makeDesktopItem,
+  copyDesktopItems,
+  makeWrapper,
+  alsa-lib,
+  dbus,
+  gtk3,
+  hidapi,
+  libGL,
+  libjack2,
+  libxcursor,
+  libxext,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxscrnsaver,
+  libxxf86vm,
+  udev,
+  vulkan-loader,
+  wayland,
+  zlib,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ultrastar-play";
+  version = "1.7.1-beta1";
+  src =
+    if stdenv.hostPlatform.isLinux then
+      fetchzip {
+        url = "https://github.com/UltraStar-Deluxe/Play/releases/download/v${finalAttrs.version}/UltraStarPlay-v${finalAttrs.version}-Linux64.tar.gz";
+        stripRoot = false;
+        hash = "sha256-ilCE1TilodHOnIqjf/HAF471PzerRFPcbKKPoNuW1bE=";
+      }
+    else if stdenv.hostPlatform.isDarwin then
+      fetchzip {
+        url = "https://github.com/UltraStar-Deluxe/Play/releases/download/v${finalAttrs.version}/UltraStarPlay-v${finalAttrs.version}-macOS.app.tar.gz";
+        stripRoot = false;
+        hash = "sha256-9GXOTOGEo2aSCC7P5Pujgv2uGBOPanv1sXxUFZncgiA=";
+      }
+    else
+      throw "Unsupported platform: ${stdenv.hostPlatform.system}";
+
+  dontBuild = true; # pre-built binary, sooo no build step
+  dontStrip = true; # Unity data files would crash strip
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    dbus
+    gtk3
+    hidapi
+    libGL
+    libjack2
+    libxcursor
+    libxext
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    libxscrnsaver
+    libxxf86vm
+    udev
+    vulkan-loader
+    wayland
+    (lib.getLib stdenv.cc.cc)
+    zlib
+  ];
+
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+    (makeDesktopItem {
+      name = "ultrastar-play";
+      exec = "ultrastar-play";
+      icon = "ultrastar-play";
+      desktopName = "UltraStar Play";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Game"
+        "Audio"
+        "Music"
+      ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+
+    mkdir -p "$out/libexec/ultrastar-play"
+    install -Dm755 "UltraStarPlay-v${finalAttrs.version}-Linux64/UltraStar Play" "$out/libexec/ultrastar-play/UltraStar Play"
+    install -Dm644 "UltraStarPlay-v${finalAttrs.version}-Linux64/UnityPlayer.so" "$out/libexec/ultrastar-play/UnityPlayer.so"
+    cp -r "UltraStarPlay-v${finalAttrs.version}-Linux64/UltraStar Play_Data" "$out/libexec/ultrastar-play/"
+
+    install -Dm644 "UltraStarPlay-v${finalAttrs.version}-Linux64/UltraStar Play_Data/Resources/UnityPlayer.png" \
+      "$out/share/icons/hicolor/128x128/apps/ultrastar-play.png"
+
+    makeWrapper "$out/libexec/ultrastar-play/UltraStar Play" "$out/bin/ultrastar-play"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications"
+    cp -r "UltraStarPlay-v${finalAttrs.version}-macOS.app" "$out/Applications/UltraStar Play.app"
+
+    makeWrapper "$out/Applications/UltraStar Play.app/Contents/MacOS/UltraStar Play" \
+      "$out/bin/ultrastar-play"
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # UnityPlayer.so dlopen()s these at runtime but they aren't in DT_NEEDED,
+    # so autoPatchelfHook cannot find them.
+    patchelf \
+      --add-needed libasound.so.2 \
+      --add-needed libdbus-1.so.3 \
+      --add-needed libGL.so.1 \
+      --add-needed libhidapi-hidraw.so.0 \
+      --add-needed libpthread.so.0 \
+      --add-needed libudev.so.1 \
+      --add-needed libvulkan.so.1 \
+      --add-needed libwayland-client.so.0 \
+      --add-needed libwayland-cursor.so.0 \
+      --add-needed libwayland-egl.so.1 \
+      --add-needed libX11.so.6 \
+      --add-needed libXcursor.so.1 \
+      --add-needed libXext.so.6 \
+      --add-needed libXi.so.6 \
+      --add-needed libXinerama.so.1 \
+      --add-needed libxkbcommon.so.0 \
+      --add-needed libXrandr.so.2 \
+      --add-needed libXss.so.1 \
+      --add-needed libXxf86vm.so.1 \
+      "$out/libexec/ultrastar-play/UnityPlayer.so"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Free and open source singing game with song editor for desktop and mobile";
+    longDescription = ''
+      UltraStar Play is a free and open source singing game.
+      The game plays an audio file, displays lyrics, notes, and optionally a
+      background video or image, while the players sing along to earn points.
+      It supports solos, duets, group play, and includes an integrated song editor.
+    '';
+    homepage = "https://usplay.net/";
+    changelog = "https://github.com/UltraStar-Deluxe/Play/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = with lib.platforms; linux ++ darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "ultrastar-play";
+  };
+})
