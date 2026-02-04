From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] winePackages: Transpose "package set set"
Date: Wed, 04 Feb 2026 18:04:51 +0000
Message-ID: <486997.patch.84f8a8a12f83@nixpkgs.nixlore.dev>
In-Reply-To: <486997@nixpkgs.nixlore.dev>
References: <486997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486997/commits/84f8a8a12f8363b312c04952c49b9786f6965ee5
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of doing `wine*Packages` for each build type, and then doing
different source versions within that, do source release and then build
type. In other words, instead of doing
`wine{buildType}Packages.${sourceRelease}`, do
`winePackages.${sourceVersion}.${buildType}`.

This is is a much more logical order, as different releases can and will
support different build variations, and also because it better reflects
the `wine-packages.nix` vs `packages.nix` vs `base.nix` division of
labor.
---
 lib/systems/default.nix                       |   2 +-
 nixos/tests/wine.nix                          |  10 +-
 pkgs/applications/emulators/wine/packages.nix | 197 +++++++++---------
 pkgs/by-name/ai/airwave/package.nix           |   4 +-
 pkgs/by-name/is/iscc/package.nix              |  13 +-
 pkgs/by-name/op/opentrack/package.nix         |   4 +-
 pkgs/by-name/sl/slushload/package.nix         |   9 +-
 pkgs/by-name/sy/synthesia/package.nix         |   9 +-
 pkgs/by-name/vi/vinegar/package.nix           |   4 +-
 pkgs/by-name/vt/vtfedit/package.nix           |   4 +-
 pkgs/by-name/wi/winbox3/package.nix           |   4 +-
 pkgs/by-name/wi/wineasio/package.nix          |  10 +-
 pkgs/by-name/ya/yabridge/package.nix          |   4 +-
 pkgs/by-name/ya/yabridgectl/package.nix       |   4 +-
 pkgs/top-level/aliases.nix                    |  16 +-
 pkgs/top-level/all-packages.nix               |  15 +-
 pkgs/top-level/wine-packages.nix              |  28 ++-
 17 files changed, 182 insertions(+), 155 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 534af380738d..cf9fbaec907b 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -376,7 +376,7 @@ let
           selectEmulator =
             pkgs:
             let
-              wine = (pkgs.winePackagesFor "wine${toString final.parsed.cpu.bits}").minimal;
+              wine = pkgs.winePackages.minimal."wine${toString final.parsed.cpu.bits}";
             in
             # Note: we guarantee that the return value is either `null` or a path
             # to an emulator program. That is, if an emulator requires additional
diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
index ebf374750a83..a41beade7b43 100644
--- a/nixos/tests/wine.nix
+++ b/nixos/tests/wine.nix
@@ -18,8 +18,8 @@ let
   hello32 = "${pkgs.pkgsCross.mingw32.hello}/bin/hello.exe";
   hello64 = "${pkgs.pkgsCross.mingwW64.hello}/bin/hello.exe";
 
-  makeWineTest = packageSet: exes: variant: rec {
-    name = "${packageSet}-${variant}";
+  makeWineTest = packageSet: wineBuild: exes: variant: rec {
+    name = "${packageSet}-${wineBuild}-${variant}";
     value = makeTest {
       inherit name;
       meta = with pkgs.lib.maintainers; {
@@ -29,7 +29,7 @@ let
       nodes.machine =
         { pkgs, ... }:
         {
-          environment.systemPackages = [ pkgs."${packageSet}"."${variant}" ];
+          environment.systemPackages = [ pkgs."${packageSet}"."${variant}"."${wineBuild}" ];
           virtualisation.diskSize = 800;
         };
 
@@ -65,10 +65,10 @@ let
 
 in
 listToAttrs (
-  map (makeWineTest "winePackages" [ hello32 ]) variants
+  map (makeWineTest "winePackages" "wine32" [ hello32 ]) variants
   ++ optionals pkgs.stdenv.hostPlatform.is64bit (
     map
-      (makeWineTest "wineWow64Packages" [
+      (makeWineTest "winePackages" "wineWow64" [
         hello32
         hello64
       ])
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index 4ca991320cd5..49426f023d59 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -1,5 +1,6 @@
 {
   stdenv_32bit,
+  config,
   lib,
   pkgs,
   pkgsi686Linux,
@@ -30,6 +31,7 @@ let
 
   # Args to pass through to base.nix (support flags, etc.)
   baseArgs = removeAttrs args [
+    "config"
     "stdenv_32bit"
     "lib"
     "pkgs"
@@ -38,99 +40,104 @@ let
     "callPackage"
     "replaceVars"
   ];
-in
-{
-  wine32 = pkgsi686Linux.callPackage ./base.nix (
-    baseArgs
-    // {
-      pname = "wine";
-      inherit version patches;
-      # Forcing these `nativeBuildInputs` used in the `staging` to come
-      # from ambient `pkgs`, rather than being provided by
-      # `pkgsi686Linux.callPackage` for that platform.
-      inherit
-        autoconf
-        hexdump
-        perl
-        python3
-        gitMinimal
-        ;
-      pkgArches = [ pkgsi686Linux ];
-      geckos = [ gecko32 ];
-      mingwGccs = with pkgsCross; [ mingw32.buildPackages.gcc ];
-      monos = [ mono ];
-      platforms = [
-        "i686-linux"
-        "x86_64-linux"
-      ];
-    }
-  );
-  wine64 = callPackage ./base.nix (
-    baseArgs
-    // {
-      pname = "wine64";
-      inherit version patches;
-      pkgArches = [ pkgs ];
-      mingwGccs = with pkgsCross; [ mingwW64.buildPackages.gcc ];
-      geckos = [ gecko64 ];
-      monos = [ mono ];
-      configureFlags = [ "--enable-win64" ];
-      platforms = [
-        "x86_64-linux"
-        "x86_64-darwin"
-      ];
-      mainProgram = "wine";
-    }
-  );
-  wineWow = callPackage ./base.nix (
-    baseArgs
-    // {
-      pname = "wine-wow";
-      inherit version patches;
-      stdenv = stdenv_32bit;
-      pkgArches = [
-        pkgs
-        pkgsi686Linux
-      ];
-      geckos = [
-        gecko32
-        gecko64
-      ];
-      mingwGccs = with pkgsCross; [
-        mingw32.buildPackages.gcc
-        mingwW64.buildPackages.gcc
-      ];
-      monos = [ mono ];
-      buildScript = replaceVars ./builder-wow.sh {
-        # pkgconfig has trouble picking the right architecture
-        pkgconfig64remove = lib.makeSearchPathOutput "dev" "lib/pkgconfig" [
-          pkgs.glib
-          pkgs.gst_all_1.gstreamer
+
+  res = {
+    wine = res.${config.wine.build or "wine32"};
+
+    wine32 = pkgsi686Linux.callPackage ./base.nix (
+      baseArgs
+      // {
+        pname = "wine";
+        inherit version patches;
+        # Forcing these `nativeBuildInputs` used in the `staging` to come
+        # from ambient `pkgs`, rather than being provided by
+        # `pkgsi686Linux.callPackage` for that platform.
+        inherit
+          autoconf
+          hexdump
+          perl
+          python3
+          gitMinimal
+          ;
+        pkgArches = [ pkgsi686Linux ];
+        geckos = [ gecko32 ];
+        mingwGccs = with pkgsCross; [ mingw32.buildPackages.gcc ];
+        monos = [ mono ];
+        platforms = [
+          "i686-linux"
+          "x86_64-linux"
+        ];
+      }
+    );
+    wine64 = callPackage ./base.nix (
+      baseArgs
+      // {
+        pname = "wine64";
+        inherit version patches;
+        pkgArches = [ pkgs ];
+        mingwGccs = with pkgsCross; [ mingwW64.buildPackages.gcc ];
+        geckos = [ gecko64 ];
+        monos = [ mono ];
+        configureFlags = [ "--enable-win64" ];
+        platforms = [
+          "x86_64-linux"
+          "x86_64-darwin"
+        ];
+        mainProgram = "wine";
+      }
+    );
+    wineWow = callPackage ./base.nix (
+      baseArgs
+      // {
+        pname = "wine-wow";
+        inherit version patches;
+        stdenv = stdenv_32bit;
+        pkgArches = [
+          pkgs
+          pkgsi686Linux
         ];
-      };
-      platforms = [ "x86_64-linux" ];
-      mainProgram = "wine";
-    }
-  );
-  wineWow64 = callPackage ./base.nix (
-    baseArgs
-    // {
-      pname = "wine-wow64";
-      inherit version patches;
-      mingwSupport = true; # Required because we request "--enable-archs=x86_64"
-      pkgArches = [ pkgs ];
-      mingwGccs = with pkgsCross; [
-        mingw32.buildPackages.gcc
-        mingwW64.buildPackages.gcc
-      ];
-      geckos = [ gecko64 ];
-      monos = [ mono ];
-      configureFlags = [ "--enable-archs=x86_64,i386" ];
-      platforms = [
-        "x86_64-linux"
-        "x86_64-darwin"
-      ];
-      mainProgram = "wine";
-    }
-  );
-}
+        geckos = [
+          gecko32
+          gecko64
+        ];
+        mingwGccs = with pkgsCross; [
+          mingw32.buildPackages.gcc
+          mingwW64.buildPackages.gcc
+        ];
+        monos = [ mono ];
+        buildScript = replaceVars ./builder-wow.sh {
+          # pkgconfig has trouble picking the right architecture
+          pkgconfig64remove = lib.makeSearchPathOutput "dev" "lib/pkgconfig" [
+            pkgs.glib
+            pkgs.gst_all_1.gstreamer
+          ];
+        };
+        platforms = [ "x86_64-linux" ];
+        mainProgram = "wine";
+      }
+    );
+    wineWow64 = callPackage ./base.nix (
+      baseArgs
+      // {
+        pname = "wine-wow64";
+        inherit version patches;
+        mingwSupport = true; # Required because we request "--enable-archs=x86_64"
+        pkgArches = [ pkgs ];
+        mingwGccs = with pkgsCross; [
+          mingw32.buildPackages.gcc
+          mingwW64.buildPackages.gcc
+        ];
+        geckos = [ gecko64 ];
+        monos = [ mono ];
+        configureFlags = [ "--enable-archs=x86_64,i386" ];
+        platforms = [
+          "x86_64-linux"
+          "x86_64-darwin"
+        ];
+        mainProgram = "wine";
+      }
+    );
+  };
+
+in
+res
diff --git a/pkgs/by-name/ai/airwave/package.nix b/pkgs/by-name/ai/airwave/package.nix
index e356bc9198de..a375791953a3 100644
--- a/pkgs/by-name/ai/airwave/package.nix
+++ b/pkgs/by-name/ai/airwave/package.nix
@@ -2,7 +2,7 @@
   lib,
   multiStdenv,
   fetchFromGitHub,
-  wineWow64Packages,
+  winePackages,
   cmake,
   makeWrapper,
   file,
@@ -12,7 +12,7 @@
 }:
 
 let
-  wine-wow64 = wineWow64Packages.stableFull;
+  wine-wow64 = winePackages.stableFull.wineWow64;
 in
 multiStdenv.mkDerivation (finalAttrs: {
   pname = "airwave";
diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
index c51d965e228f..754c2a281d7f 100644
--- a/pkgs/by-name/is/iscc/package.nix
+++ b/pkgs/by-name/is/iscc/package.nix
@@ -3,13 +3,14 @@
   fetchurl,
   innoextract,
   runtimeShell,
-  wineWow64Packages,
+  winePackages_stable,
   lib,
 }:
 
 let
   version = "6.2.2";
   majorVersion = builtins.substring 0 1 version;
+  wine = winePackages_stable.wineWow64;
 in
 stdenv.mkDerivation rec {
   pname = "iscc";
@@ -20,7 +21,7 @@ stdenv.mkDerivation rec {
   };
   nativeBuildInputs = [
     innoextract
-    wineWow64Packages.stable
+    wine
   ];
   unpackPhase = ''
     runHook preUnpack
@@ -35,14 +36,14 @@ stdenv.mkDerivation rec {
 
     cat << 'EOF' > "$out/bin/iscc"
     #!${runtimeShell}
-    export PATH=${wineWow64Packages.stable}/bin:$PATH
+    export PATH=${wine}/bin:$PATH
     export WINEDLLOVERRIDES="mscoree=" # disable mono
 
     # Solves PermissionError: [Errno 13] Permission denied: '/homeless-shelter/.wine'
     export HOME=$(mktemp -d)
 
-    wineInputFile=$(${wineWow64Packages.stable}/bin/wine winepath -w $1)
-    ${wineWow64Packages.stable}/bin/wine "$out/bin/ISCC.exe" "$wineInputFile"
+    wineInputFile=$(${wine}/bin/wine winepath -w $1)
+    ${wine}/bin/wine "$out/bin/ISCC.exe" "$wineInputFile"
     EOF
 
     substituteInPlace $out/bin/iscc \
@@ -63,6 +64,6 @@ stdenv.mkDerivation rec {
     changelog = "https://jrsoftware.org/files/is6-whatsnew.htm";
     license = lib.licenses.unfreeRedistributable;
     maintainers = [ ];
-    platforms = wineWow64Packages.stable.meta.platforms;
+    platforms = wine.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 57cb9562ff9a..3dd53bcb5256 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -15,7 +15,7 @@
   libxdmcp,
   libevdev,
   makeDesktopItem,
-  wineWow64Packages,
+  winePackages_stable,
   onnxruntime,
   nix-update-script,
   v4l-utils,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     qt6.wrapQtAppsHook
   ]
-  ++ lib.optionals withWine [ wineWow64Packages.stable ];
+  ++ lib.optionals withWine [ winePackages_stable.wineWow64 ];
 
   buildInputs = [
     finalAttrs.aruco
diff --git a/pkgs/by-name/sl/slushload/package.nix b/pkgs/by-name/sl/slushload/package.nix
index 78e61950ce9a..0e937cf6b407 100644
--- a/pkgs/by-name/sl/slushload/package.nix
+++ b/pkgs/by-name/sl/slushload/package.nix
@@ -3,8 +3,11 @@
   stdenvNoCC,
   fetchzip,
   makeWrapper,
-  wineWow64Packages,
+  winePackages_stable,
 }:
+let
+  wine = winePackages_stable.wineWow64;
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "slushload";
   version = "3";
@@ -25,7 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/{bin,share}
-    makeWrapper ${wineWow64Packages.stable}/bin/wine $out/bin/slushload \
+    makeWrapper ${wine}/bin/wine $out/bin/slushload \
       --set WINEDEBUG "-all" \
       --run "export WINEPREFIX=''${XDG_DATA_HOME:-\$HOME/.local/share}/slushload" \
       --add-flags $src/slushload_v3.exe
@@ -42,7 +45,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     mainProgram = "slushload";
-    platforms = wineWow64Packages.stable.meta.platforms;
+    platforms = wine.meta.platforms;
     maintainers = with lib.maintainers; [ matthewcroughan ];
   };
 })
diff --git a/pkgs/by-name/sy/synthesia/package.nix b/pkgs/by-name/sy/synthesia/package.nix
index e5f913b2ce6b..6cd3c1e6b272 100644
--- a/pkgs/by-name/sy/synthesia/package.nix
+++ b/pkgs/by-name/sy/synthesia/package.nix
@@ -5,10 +5,11 @@
   runtimeShell,
   copyDesktopItems,
   makeDesktopItem,
-  wineWow64Packages,
+  winePackages_stable,
 }:
 
 let
+  wine = winePackages_stable.wineWow64;
   icon = fetchurl {
     name = "synthesia.png";
     url = "https://cdn.synthesia.app/images/headerIcon.png";
@@ -36,7 +37,7 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [
     copyDesktopItems
-    wineWow64Packages.stable
+    wine
   ];
 
   src = fetchurl {
@@ -53,7 +54,7 @@ stdenvNoCC.mkDerivation rec {
     mkdir -p $out/bin
     cat <<'EOF' > $out/bin/synthesia
     #!${runtimeShell}
-    export PATH=${wineWow64Packages.stable}/bin:$PATH
+    export PATH=${wine}/bin:$PATH
     export WINEARCH=win64
     export WINEPREFIX="''${SYNTHESIA_HOME:-"''${XDG_DATA_HOME:-"''${HOME}/.local/share"}/synthesia"}/wine"
     export WINEDLLOVERRIDES="mscoree=" # disable mono
@@ -75,6 +76,6 @@ stdenvNoCC.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ ners ];
-    platforms = wineWow64Packages.stable.meta.platforms;
+    platforms = wine.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index c136b810324e..954849150c9e 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildGoModule,
-  wine64Packages,
+  winePackages,
   fetchFromGitHub,
   glib,
   makeBinaryWrapper,
@@ -36,7 +36,7 @@ let
   };
 
   wine =
-    (wine64Packages.stable.override {
+    (winePackages.stable.wine64.override {
       dbusSupport = true;
       embedInstallers = true;
       pulseaudioSupport = true;
diff --git a/pkgs/by-name/vt/vtfedit/package.nix b/pkgs/by-name/vt/vtfedit/package.nix
index d89994f0487f..e53563f9349c 100644
--- a/pkgs/by-name/vt/vtfedit/package.nix
+++ b/pkgs/by-name/vt/vtfedit/package.nix
@@ -7,11 +7,11 @@
 
   copyDesktopItems,
   makeWrapper,
-  wineWow64Packages,
+  winePackages,
   winetricks,
 }:
 let
-  wine = wineWow64Packages.staging;
+  wine = winePackages.staging.wineWow64;
 in
 stdenv.mkDerivation rec {
   pname = "vtfedit";
diff --git a/pkgs/by-name/wi/winbox3/package.nix b/pkgs/by-name/wi/winbox3/package.nix
index 381cacad82f8..74460cd81ef8 100644
--- a/pkgs/by-name/wi/winbox3/package.nix
+++ b/pkgs/by-name/wi/winbox3/package.nix
@@ -5,11 +5,11 @@
   copyDesktopItems,
   makeDesktopItem,
   makeBinaryWrapper,
-  wineWow64Packages,
+  winePackages_stable,
 }:
 
 let
-  wine = wineWow64Packages.stable;
+  wine = winePackages_stable.wineWow64;
   # The icon is also from the winbox AUR package (see above).
   icon = fetchurl {
     name = "winbox.png";
diff --git a/pkgs/by-name/wi/wineasio/package.nix b/pkgs/by-name/wi/wineasio/package.nix
index c5705daba044..8c182c1e7202 100644
--- a/pkgs/by-name/wi/wineasio/package.nix
+++ b/pkgs/by-name/wi/wineasio/package.nix
@@ -4,12 +4,16 @@
   fetchFromGitHub,
   libjack2,
   pkg-config,
-  wineWow64Packages,
+  winePackages_stable,
   python3,
   python3Packages,
   qt6,
 }:
 
+let
+  wine = winePackages_stable.wineWow64;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "wineasio";
   version = "1.3.0";
@@ -52,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    wineWow64Packages.stable
+    wine
   ];
 
   buildInputs = [
@@ -61,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontConfigure = true;
 
-  makeFlags = [ "PREFIX=${wineWow64Packages.stable}" ];
+  makeFlags = [ "PREFIX=${wine}" ];
 
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/by-name/ya/yabridge/package.nix b/pkgs/by-name/ya/yabridge/package.nix
index e5f0ee796df9..3ba63453065a 100644
--- a/pkgs/by-name/ya/yabridge/package.nix
+++ b/pkgs/by-name/ya/yabridge/package.nix
@@ -7,13 +7,13 @@
   meson,
   ninja,
   pkg-config,
-  wineWow64Packages,
+  winePackages,
   libxcb,
   nix-update-script,
 }:
 
 let
-  wine = wineWow64Packages.yabridge;
+  wine = winePackages.yabridge.wineWow64;
 
   # Derived from subprojects/asio.wrap
   asio = fetchFromGitHub {
diff --git a/pkgs/by-name/ya/yabridgectl/package.nix b/pkgs/by-name/ya/yabridgectl/package.nix
index 00ec166df7df..5e2f74957ac1 100644
--- a/pkgs/by-name/ya/yabridgectl/package.nix
+++ b/pkgs/by-name/ya/yabridgectl/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   yabridge,
   makeWrapper,
-  wineWow64Packages,
+  winePackages,
 }:
 
 rustPlatform.buildRustPackage {
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage {
     wrapProgram "$out/bin/yabridgectl" \
       --prefix PATH : ${
         lib.makeBinPath [
-          wineWow64Packages.yabridge # winedump
+          winePackages.yabridge.wineWow64 # winedump
         ]
       }
   '';
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3e1c4acc1f0c..f923c07e630c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2019,12 +2019,18 @@ mapAliases {
   wifi-password = throw "'wifi-password' has been removed as it was unmaintained upstream"; # Added 2025-08-29
   win-pvdrivers = throw "'win-pvdrivers' has been removed as it was subject to the Xen build machine compromise (XSN-01) and has open security vulnerabilities (XSA-468)"; # Added 2025-08-29
   win-virtio = throw "'win-virtio' has been renamed to/replaced by 'virtio-win'"; # Converted to throw 2025-10-27
+  wine64Packages = winePackagesFor "wine64";
+  winePackagesFor =
+    wineBuild:
+    lib.mapAttrs (
+      _: builds:
+      warnAlias
+        "'winePackagesFor' is deprecated as it is no longer preferred by upstream. Use 'winePackages' instead, which now contains all variants"
+        (builds.${wineBuild} or builds)
+    ) winePackages;
   wineWayland = throw "'wineWayland' has been renamed to/replaced by 'wine-wayland'"; # Converted to throw 2025-10-27
-  wineWowPackages =
-    warnAlias
-      "'wineWowPackages' is deprecated as it is no longer preferred by upstream. Use wineWow64Packages instead"
-      lib.recurseIntoAttrs
-      (winePackagesFor "wineWow");
+  wineWow64Packages = winePackagesFor "wineWow64";
+  wineWowPackages = (winePackagesFor "wineWow");
   wingpanel-indicator-ayatana = throw "'wingpanel-indicator-ayatana' has been removed as it is archived upstream and doesn't work with pantheon 8 and onwards. Use wingpanel-indicator-namarupa instead"; # Added 2026-01-14
   winhelpcgi = throw "'winhelpcgi' has been removed as it was unmaintained upstream and broken with GCC 14"; # Added 2025-06-14
   wireshark-qt = warnAlias "'wireshark-qt' has been renamed to/replaced by 'wireshark'" wireshark; # Added 2026-01-23
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1741a298f230..cdfe92194305 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12476,18 +12476,15 @@ with pkgs;
 
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
 
-  winePackagesFor = wineBuild: callPackage ./wine-packages.nix { inherit wineBuild; };
+  winePackages = callPackage ./wine-packages.nix { };
+  winePackages_stable = winePackages.stable;
 
-  winePackages = recurseIntoAttrs (winePackagesFor (config.wine.build or "wine32"));
-  wine64Packages = recurseIntoAttrs (winePackagesFor "wine64");
-  wineWow64Packages = recurseIntoAttrs (winePackagesFor "wineWow64");
+  wine = winePackages.full.wine;
+  wine64 = winePackages.full.wine64;
 
-  wine = winePackages.full;
-  wine64 = wine64Packages.full;
+  wine-staging = lowPrio winePackages.stagingFull.wine;
 
-  wine-staging = lowPrio winePackages.stagingFull;
-
-  wine-wayland = lowPrio winePackages.waylandFull;
+  wine-wayland = lowPrio winePackages.waylandFull.wine;
 
   inherit (callPackage ../servers/web-apps/wordpress { })
     wordpress
diff --git a/pkgs/top-level/wine-packages.nix b/pkgs/top-level/wine-packages.nix
index bb5ac01815d3..bb55ea317394 100644
--- a/pkgs/top-level/wine-packages.nix
+++ b/pkgs/top-level/wine-packages.nix
@@ -5,7 +5,6 @@
   # not for anything bound in the package set, do note
   pkgs,
   newScope,
-  wineBuild,
 }:
 
 let
@@ -88,8 +87,8 @@ lib.makeExtensible (
 
     defaultRelease = config.wine.release or "stable";
 
-    mkWine =
-      flags: info: (callPackage ../applications/emulators/wine/packages.nix (flags // info)).${wineBuild};
+    # Returns { wine32, wine64, wineWow, wineWow64 } for given flags and release info
+    mkWine = flags: info: callPackage ../applications/emulators/wine/packages.nix (flags // info);
 
     mkVariants = flags: lib.mapAttrs (_: mkWine flags) (removeAttrs releaseInfo [ "yabridge" ]);
 
@@ -100,7 +99,7 @@ lib.makeExtensible (
   bases
   // lib.mapAttrs' (name: pkg: lib.nameValuePair "${name}Full" pkg) fulls
   // {
-    inherit callPackage wineBuild;
+    inherit callPackage;
 
     fonts = callPackage ../applications/emulators/wine/fonts.nix { };
 
@@ -110,12 +109,21 @@ lib.makeExtensible (
 
     yabridge =
       let
-        yabridge = (mkWine baseFlags releaseInfo.yabridge).overrideAttrs (old: {
-          env = old.env // {
-            NIX_CFLAGS_COMPILE = "-std=gnu17";
-          };
-        });
+        builds = mkWine baseFlags releaseInfo.yabridge;
+        applyOverride =
+          pkg:
+          pkg.overrideAttrs (old: {
+            env = old.env // {
+              NIX_CFLAGS_COMPILE = "-std=gnu17";
+            };
+          });
       in
-      if wineBuild == "wineWow" then yabridge else lib.dontDistribute yabridge;
+      lib.mapAttrs (
+        name: pkg:
+        let
+          modified = applyOverride pkg;
+        in
+        if name == "wineWow" then modified else lib.dontDistribute modified
+      ) builds;
   }
 )
