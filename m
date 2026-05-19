From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osu-lazer: built on darwin
Date: Tue, 19 May 2026 14:41:03 +0000
Message-ID: <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
In-Reply-To: <521962@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962/commits/1ab09e095d86fd4b539d83a9282fba40946f5e51
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/os/osu-lazer/package.nix | 120 +++++++++++++++++++++-----
 1 file changed, 99 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 42a7e8fc9439..cf4cffb6e535 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -7,18 +7,22 @@
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
+  makeBinaryWrapper,
   ffmpeg,
-  alsa-lib,
   SDL2,
   sdl3,
-  lttng-ust,
-  numactl,
   libglvnd,
-  libxi,
-  udev,
   vulkan-loader,
   nix-update-script,
+  icnsify,
   nativeWayland ? false,
+
+  # Linux-only dependencies
+  lttng-ust,
+  alsa-lib,
+  numactl,
+  libxi,
+  udev,
 }:
 
 buildDotnetModule (finalAttrs: {
@@ -39,17 +43,25 @@ buildDotnetModule (finalAttrs: {
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
   nativeBuildInputs = [
-    copyDesktopItems
     makeWrapper
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    copyDesktopItems
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    icnsify
+    makeBinaryWrapper
   ];
 
   runtimeDeps = [
     ffmpeg
-    alsa-lib
     SDL2
     sdl3
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
     lttng-ust
     numactl
+    alsa-lib
 
     # needed to avoid:
     # Failed to create SDL window. SDL Error: Could not initialize OpenGL / GLES library
@@ -69,19 +81,88 @@ buildDotnetModule (finalAttrs: {
 
   executables = [ "osu!" ];
 
+  makeWrapperArgs = [
+    "--set"
+    "OSU_EXTERNAL_UPDATE_PROVIDER"
+    "1"
+  ]
+  ++ lib.optionals (nativeWayland && stdenvNoCC.hostPlatform.isLinux) [
+    "--set"
+    "SDL_VIDEODRIVER"
+    "wayland"
+  ];
+
   fixupPhase = ''
     runHook preFixup
 
-    wrapProgram $out/bin/osu! \
-      ${lib.optionalString nativeWayland "--set SDL_VIDEODRIVER wayland"} \
-      --set OSU_EXTERNAL_UPDATE_PROVIDER 1
-
-    for i in 16 32 48 64 96 128 256 512 1024; do
-      install -D ./assets/lazer.png $out/share/icons/hicolor/''${i}x$i/apps/osu.png
-    done
-
-    ln -sft $out/lib/${finalAttrs.pname} ${SDL2}/lib/libSDL2${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
-    ln -sft $out/lib/${finalAttrs.pname} ${sdl3}/lib/libSDL3${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
+    ${lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+      for i in 16 32 48 64 96 128 256 512 1024; do
+        install -D ./assets/lazer.png $out/share/icons/hicolor/''${i}x$i/apps/osu.png
+      done
+
+      ln -sft $out/lib/${finalAttrs.pname} ${SDL2}/lib/libSDL2${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
+      ln -sft $out/lib/${finalAttrs.pname} ${sdl3}/lib/libSDL3${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
+    ''}
+
+    ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+      OSU_CONTENTS="$out/Applications/osu!.app/Contents"
+      mkdir -p "$OSU_CONTENTS/Resources"
+
+      # Keep the published apphost and its companion files beside one another
+      # inside the bundle. This preserves the bundle identity for the process
+      # launched by Launch Services and leaves the CLI path available.
+      mv "$out/lib/osu-lazer" "$OSU_CONTENTS/MacOS"
+      ln -s "$OSU_CONTENTS/MacOS" "$out/lib/osu-lazer"
+
+      # Generate a proper macOS Info.plist (osu.iOS/Info.plist is iOS-only with LSRequiresIPhoneOS)
+      cat > "$OSU_CONTENTS/Info.plist" <<EOF
+      <?xml version="1.0" encoding="UTF-8"?>
+      <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+      <plist version="1.0"><dict>
+        <key>CFBundleName</key><string>osu!</string>
+        <key>CFBundleDisplayName</key><string>osu!</string>
+        <key>CFBundleIdentifier</key><string>sh.ppy.osu.lazer</string>
+        <key>CFBundleVersion</key><string>${finalAttrs.version}</string>
+        <key>CFBundleShortVersionString</key><string>${finalAttrs.version}</string>
+        <key>CFBundlePackageType</key><string>APPL</string>
+        <key>CFBundleSignature</key><string>????</string>
+        <key>CFBundleExecutable</key><string>osu!</string>
+        <key>CFBundleIconFile</key><string>AppIcon</string>
+        <key>NSHighResolutionCapable</key><true/>
+        <key>LSMinimumSystemVersion</key><string>11.0</string>
+        <key>CFBundleDocumentTypes</key><array>
+          <dict>
+            <key>CFBundleTypeName</key><string>osu! beatmap</string>
+            <key>CFBundleTypeExtensions</key><array><string>osz</string><string>osk</string></array>
+            <key>CFBundleTypeRole</key><string>Viewer</string>
+            <key>LSHandlerRank</key><string>Owner</string>
+          </dict>
+          <dict>
+            <key>CFBundleTypeName</key><string>osu! replay</string>
+            <key>CFBundleTypeExtensions</key><array><string>osr</string></array>
+            <key>CFBundleTypeRole</key><string>Viewer</string>
+            <key>LSHandlerRank</key><string>Owner</string>
+          </dict>
+        </array>
+        <key>CFBundleURLTypes</key><array>
+          <dict><key>CFBundleURLSchemes</key><array><string>osu</string><string>osump</string></array><key>CFBundleTypeRole</key><string>Editor</string></dict>
+        </array>
+      </dict></plist>
+      EOF
+
+      icnsify ./assets/lazer.png --output "$OSU_CONTENTS/Resources/AppIcon.icns"
+
+      # Keep the actual apphost in Contents/MacOS so NSBundle resolves the app
+      # identity. Reuse the dotnet hook's runtime environment wrapper, then put
+      # the compiled launcher at CFBundleExecutable for Launch Services.
+      mv "$OSU_CONTENTS/MacOS/osu!" "$OSU_CONTENTS/MacOS/.osu!-wrapped"
+      wrapDotnetProgram \
+        "$OSU_CONTENTS/MacOS/.osu!-wrapped" \
+        "$OSU_CONTENTS/MacOS/.osu!-shell-wrapper"
+      makeBinaryWrapper \
+        "$OSU_CONTENTS/MacOS/.osu!-shell-wrapper" \
+        "$OSU_CONTENTS/MacOS/osu!"
+    ''}
 
     runHook postFixup
   '';
@@ -119,10 +200,7 @@ buildDotnetModule (finalAttrs: {
       Guanran928
       philocalyst
     ];
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
+    platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "osu!";
   };
 })
