From: "AkosSeres" <AkosSeres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] middleclick: init at 3.2.0
Date: Mon, 20 Jul 2026 20:06:21 +0000
Message-ID: <543327.c5026758155@nixpkgs.nixlore.dev>
In-Reply-To: <543327@nixpkgs.nixlore.dev>
References: <543327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543327#issuecomment-5026758155
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a specific thing that breaks if this isn't signed?

According to my testing, the Accessibility permission will break after each update when building from source (and using ad-hoc signing). If the developer signing is used by shipping release binaries, this is resolved as macos can identify the app based on the developer signature.

Btw, the source build is pretty complicated, as the Switft version and the xcode project file format is not compatible with nixpkgs, so the build had to be hand-rolled:

See here
`default.nix`
```nix
{
  lib,
  actool,
  apple-sdk,
  fetchFromGitHub,
  libicns,
  lld,
  nix-update-script,
  rcodesign,
  swiftPackages,
}:

let
  inherit (swiftPackages) stdenv swift;

  # The nixpkgs Swift 5.10 toolchain defaults to a macOS 14 deployment target.
  deploymentTarget = "14.0";

  infoPlist =
    version:
    lib.generators.toPlist { escape = true; } {
      CFBundleDevelopmentRegion = "en";
      CFBundleDisplayName = "MiddleClick";
      CFBundleExecutable = "MiddleClick";
      CFBundleIconFile = "AppIcon";
      CFBundleIconName = "AppIcon";
      CFBundleIdentifier = "art.ginzburg.MiddleClick";
      CFBundleInfoDictionaryVersion = "6.0";
      CFBundleName = "MiddleClick";
      CFBundlePackageType = "APPL";
      CFBundleShortVersionString = version;
      CFBundleSupportedPlatforms = [ "MacOSX" ];
      CFBundleVersion = "29";
      LSApplicationCategoryType = "public.app-category.productivity";
      LSMinimumSystemVersion = deploymentTarget;
      LSUIElement = true;
      NSHumanReadableCopyright = "© 2019-2025 Arthur Ginzburg";
    };
in
stdenv.mkDerivation (finalAttrs: {
  pname = "middleclick";
  version = "3.2.0";

  src = fetchFromGitHub {
    owner = "artginzburg";
    repo = "MiddleClick";
    tag = finalAttrs.version;
    hash = "sha256-+XExU3OviIWX7z4LqfJxUMkL/7tezms2iL5xRUTsEtI=";
  };

  patches = [ ./swift-5.10-compat.patch ];

  strictDeps = true;
  dontConfigure = true;

  nativeBuildInputs = [
    actool
    libicns
    lld
    rcodesign
    swift
  ];

  buildInputs = [ apple-sdk ];

  # ConfigCore's package manifest requires Swift 6, so compile the local
  # package sources directly as Swift 5 modules instead of invoking SwiftPM.
  buildPhase = ''
    runHook preBuild

    buildDir="$PWD/build"
    mkdir -p "$buildDir"

    mapfile -d ''' configSources < <(
      find ConfigCore/Sources/ConfigCore -name '*.swift' -print0
    )
    swiftc -swift-version 5 -O -parse-as-library \
      -emit-module -emit-library -static \
      -module-name ConfigCore \
      -emit-module-path "$buildDir/ConfigCore.swiftmodule" \
      "''${configSources[@]}" \
      -o "$buildDir/libConfigCore.a"

    swiftc -swift-version 5 -O -parse-as-library \
      -emit-module -emit-library -static \
      -module-name MoreTouchCore \
      -emit-module-path "$buildDir/MoreTouchCore.swiftmodule" \
      -Xcc -I"$PWD/MoreTouch/Sources/MultitouchSupport" \
      MoreTouch/Sources/MoreTouchCore/Core.swift \
      -o "$buildDir/libMoreTouchCore.a"

    mapfile -d ''' appSources < <(find MiddleClick -name '*.swift' -print0)
    swiftc -swift-version 5 -O -use-ld=lld \
      -emit-executable -module-name MiddleClick \
      -I "$buildDir" -L "$buildDir" \
      -lConfigCore -lMoreTouchCore \
      -Xcc -I"$PWD/MoreTouch/Sources/MultitouchSupport" \
      -F/System/Library/PrivateFrameworks \
      -framework MultitouchSupport \
      "''${appSources[@]}" \
      -o "$buildDir/MiddleClick"

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    app="$out/Applications/MiddleClick.app"
    mkdir -p "$app/Contents/"{MacOS,Resources}

    install -m755 build/MiddleClick "$app/Contents/MacOS/MiddleClick"
    printf '%s' ${lib.escapeShellArg (infoPlist finalAttrs.version)} > "$app/Contents/Info.plist"
    printf 'APPL????' > "$app/Contents/PkgInfo"

    actool --compile "$app/Contents/Resources" \
      --platform macosx \
      --minimum-deployment-target ${deploymentTarget} \
      --output-partial-info-plist /dev/null \
      MiddleClick/Images.xcassets \
      >/dev/null

    # The open-source actool emits Assets.car but not the standalone icon that
    # Finder uses for app bundles.
    png2icns "$app/Contents/Resources/AppIcon.icns" \
      MiddleClick/Images.xcassets/AppIcon.appiconset/icon_{16,32,128,256}p.png

    runHook postInstall
  '';

  postFixup = ''
    ${lib.getExe rcodesign} sign \
      --code-signature-flags runtime \
      --entitlements-xml-file ${finalAttrs.src}/MiddleClick/MiddleClick.entitlements \
      "$out/Applications/MiddleClick.app"
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Utility for emulating middle clicks with trackpad and Magic Mouse gestures";
    homepage = "https://github.com/artginzburg/MiddleClick";
    changelog = "https://github.com/artginzburg/MiddleClick/releases/tag/${finalAttrs.version}";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ akosseres ];
    platforms = lib.platforms.darwin;
    sourceProvenance = with lib.sourceTypes; [ fromSource ];
  };
})
```
`swift-5.10-compat.patch`
```diff
--- a/MiddleClick/TrayMenu.swift
+++ b/MiddleClick/TrayMenu.swift
@@ -133,7 +133,7 @@
   }

   private func createStatusIcon() -> NSImage {
-    let icon = NSImage.statusIcon
+    let icon = NSImage(named: "StatusIcon")!
     icon.size = CGSize(width: 25, height: 25)
     return icon
   }
--- a/MiddleClick/main.swift
+++ b/MiddleClick/main.swift
@@ -1,21 +1,26 @@
 import AppKit

-private let app = NSApplication.shared
+@MainActor private let app = NSApplication.shared
+@MainActor var accessibilityMonitor: AccessibilityMonitor!
+@MainActor var controller: Controller!
+@MainActor var trayMenu: TrayMenu!

-UserDefaultsMigration.migrateIfNeeded()
+MainActor.assumeIsolated {
+  UserDefaultsMigration.migrateIfNeeded()

-let accessibilityMonitor = AccessibilityMonitor()
+  accessibilityMonitor = AccessibilityMonitor()
+  controller = Controller()
+  trayMenu = TrayMenu()

-let controller = Controller()
-controller.start()
+  controller.start()

-let trayMenu = TrayMenu()
 #if DEBUG
-trayMenu.restartListeners = controller.restartListeners
+  trayMenu.restartListeners = controller.restartListeners
 #endif

-accessibilityMonitor.start()
+  accessibilityMonitor.start()

-app.delegate = trayMenu
+  app.delegate = trayMenu

-app.run()
+  app.run()
+}
```
