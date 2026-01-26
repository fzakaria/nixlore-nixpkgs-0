From: "hideyosh1" <penelope.zhong@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wine: move packages that depend on wineWow to wineWow64 as preferred by upstream
Date: Mon, 26 Jan 2026 20:47:50 +0000
Message-ID: <484145.patch.3171f5a7bc3a@nixpkgs.nixlore.dev>
In-Reply-To: <484145@nixpkgs.nixlore.dev>
References: <484145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484145/commits/3171f5a7bc3a0b263c942af39e57b8d3a3c5609d
X-GitHub-Login: hideyosh1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moves opentrack, slushload, synthesia, vtfedit, wineasio, winbox,
yabridge

this is a breaking change because old wine prefixes will likely have
data loss!
---
 nixos/doc/manual/release-notes/rl-2605.section.md |  2 ++
 nixos/tests/wine.nix                              | 11 +----------
 pkgs/by-name/ai/airwave/package.nix               |  6 +++---
 pkgs/by-name/op/opentrack/package.nix             |  4 ++--
 pkgs/by-name/sl/slushload/package.nix             |  5 +++--
 pkgs/by-name/sy/synthesia/package.nix             |  8 ++++----
 pkgs/by-name/vt/vtfedit/package.nix               |  4 ++--
 pkgs/by-name/wi/winbox3/package.nix               |  4 ++--
 pkgs/by-name/wi/wineasio/package.nix              |  6 +++---
 pkgs/by-name/ya/yabridge/package.nix              |  4 ++--
 pkgs/by-name/ya/yabridgectl/package.nix           |  4 ++--
 11 files changed, 26 insertions(+), 32 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index fc565f9c880b..86b1fde65f2a 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -58,6 +58,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `opentrack`, `slushload`, `synthesia`, `vtfedit`, `winbox`, `wineasio`, and `yabridge` use wineWow64Packages instead of wineWowPackages as wine versions >= 11.0 have deprecated wineWowPackages. As such, the prefixes for these packages are NOT backwards compatible and need to be regenerated with potential for data loss.
+
 - `services.crabfit` was removed because its upstream packages are unmaintained and insecure.
 
 - `services.tandoor-recipes` now uses a sub-directory for media files by default starting with `26.05`. Existing setups should move media files out of the data directory and adjust `services.tandoor-recipes.extraConfig.MEDIA_ROOT` accordingly. See [Migrating media files for pre 26.05 installations](#module-services-tandoor-recipes-migrating-media).
diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
index 321469f72e68..ebf374750a83 100644
--- a/nixos/tests/wine.nix
+++ b/nixos/tests/wine.nix
@@ -68,21 +68,12 @@ listToAttrs (
   map (makeWineTest "winePackages" [ hello32 ]) variants
   ++ optionals pkgs.stdenv.hostPlatform.is64bit (
     map
-      (makeWineTest "wineWowPackages" [
+      (makeWineTest "wineWow64Packages" [
         hello32
         hello64
       ])
       # This wayland combination times out after spending many hours.
       # https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.wine.wineWowPackages-wayland.x86_64-linux
       (pkgs.lib.remove "wayland" variants)
-    ++
-      map
-        (makeWineTest "wineWow64Packages" [
-          hello32
-          hello64
-        ])
-        # This wayland combination times out after spending many hours.
-        # https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.wine.wineWowPackages-wayland.x86_64-linux
-        (pkgs.lib.remove "wayland" variants)
   )
 )
diff --git a/pkgs/by-name/ai/airwave/package.nix b/pkgs/by-name/ai/airwave/package.nix
index 4f2a4e455157..e356bc9198de 100644
--- a/pkgs/by-name/ai/airwave/package.nix
+++ b/pkgs/by-name/ai/airwave/package.nix
@@ -2,7 +2,7 @@
   lib,
   multiStdenv,
   fetchFromGitHub,
-  wineWowPackages,
+  wineWow64Packages,
   cmake,
   makeWrapper,
   file,
@@ -12,7 +12,7 @@
 }:
 
 let
-  wine-wow64 = wineWowPackages.stableFull;
+  wine-wow64 = wineWow64Packages.stableFull;
 in
 multiStdenv.mkDerivation (finalAttrs: {
   pname = "airwave";
@@ -65,7 +65,7 @@ multiStdenv.mkDerivation (finalAttrs: {
     mkdir $out/bin
     mv $out/libexec/airwave-manager $out/bin
     wrapProgram $out/libexec/airwave-host-32.exe --set WINELOADER ${lib.getExe' wine-wow64 "wine"}
-    wrapProgram $out/libexec/airwave-host-64.exe --set WINELOADER ${lib.getExe' wine-wow64 "wine64"}
+    wrapProgram $out/libexec/airwave-host-64.exe --set WINELOADER ${lib.getExe' wine-wow64 "wine"}
   '';
 
   meta = {
diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 3f0e59c1947a..dfe8a2387ad1 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -15,7 +15,7 @@
   libxdmcp,
   libevdev,
   makeDesktopItem,
-  wineWowPackages,
+  wineWow64Packages,
   onnxruntime,
   nix-update-script,
   withWine ? stdenv.targetPlatform.isx86_64,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     qt6.wrapQtAppsHook
   ]
-  ++ lib.optionals withWine [ wineWowPackages.stable ];
+  ++ lib.optionals withWine [ wineWow64Packages.stable ];
 
   buildInputs = [
     finalAttrs.aruco
diff --git a/pkgs/by-name/sl/slushload/package.nix b/pkgs/by-name/sl/slushload/package.nix
index 38f3fad72542..78e61950ce9a 100644
--- a/pkgs/by-name/sl/slushload/package.nix
+++ b/pkgs/by-name/sl/slushload/package.nix
@@ -3,7 +3,7 @@
   stdenvNoCC,
   fetchzip,
   makeWrapper,
-  wineWowPackages,
+  wineWow64Packages,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "slushload";
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/{bin,share}
-    makeWrapper ${wineWowPackages.base}/bin/wine $out/bin/slushload \
+    makeWrapper ${wineWow64Packages.stable}/bin/wine $out/bin/slushload \
       --set WINEDEBUG "-all" \
       --run "export WINEPREFIX=''${XDG_DATA_HOME:-\$HOME/.local/share}/slushload" \
       --add-flags $src/slushload_v3.exe
@@ -42,6 +42,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     mainProgram = "slushload";
+    platforms = wineWow64Packages.stable.meta.platforms;
     maintainers = with lib.maintainers; [ matthewcroughan ];
   };
 })
diff --git a/pkgs/by-name/sy/synthesia/package.nix b/pkgs/by-name/sy/synthesia/package.nix
index c55a6540c328..e5f913b2ce6b 100644
--- a/pkgs/by-name/sy/synthesia/package.nix
+++ b/pkgs/by-name/sy/synthesia/package.nix
@@ -5,7 +5,7 @@
   runtimeShell,
   copyDesktopItems,
   makeDesktopItem,
-  wineWowPackages,
+  wineWow64Packages,
 }:
 
 let
@@ -36,7 +36,7 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [
     copyDesktopItems
-    wineWowPackages.stable
+    wineWow64Packages.stable
   ];
 
   src = fetchurl {
@@ -53,7 +53,7 @@ stdenvNoCC.mkDerivation rec {
     mkdir -p $out/bin
     cat <<'EOF' > $out/bin/synthesia
     #!${runtimeShell}
-    export PATH=${wineWowPackages.stable}/bin:$PATH
+    export PATH=${wineWow64Packages.stable}/bin:$PATH
     export WINEARCH=win64
     export WINEPREFIX="''${SYNTHESIA_HOME:-"''${XDG_DATA_HOME:-"''${HOME}/.local/share"}/synthesia"}/wine"
     export WINEDLLOVERRIDES="mscoree=" # disable mono
@@ -75,6 +75,6 @@ stdenvNoCC.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ ners ];
-    platforms = wineWowPackages.stable.meta.platforms;
+    platforms = wineWow64Packages.stable.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/vt/vtfedit/package.nix b/pkgs/by-name/vt/vtfedit/package.nix
index 525eaf3ec79a..43cb881877f0 100644
--- a/pkgs/by-name/vt/vtfedit/package.nix
+++ b/pkgs/by-name/vt/vtfedit/package.nix
@@ -7,11 +7,11 @@
 
   copyDesktopItems,
   makeWrapper,
-  wineWowPackages,
+  wineWow64Packages,
   winetricks,
 }:
 let
-  wine = wineWowPackages.staging;
+  wine = wineWow64Packages.staging;
 in
 stdenv.mkDerivation rec {
   pname = "vtfedit";
diff --git a/pkgs/by-name/wi/winbox3/package.nix b/pkgs/by-name/wi/winbox3/package.nix
index f9687ca6785c..21760af2fa77 100644
--- a/pkgs/by-name/wi/winbox3/package.nix
+++ b/pkgs/by-name/wi/winbox3/package.nix
@@ -5,11 +5,11 @@
   copyDesktopItems,
   makeDesktopItem,
   makeBinaryWrapper,
-  wineWowPackages,
+  wineWow64Packages,
 }:
 
 let
-  wine = wineWowPackages.stable;
+  wine = wineWow64Packages.stable;
   # The icon is also from the winbox AUR package (see above).
   icon = fetchurl {
     name = "winbox.png";
diff --git a/pkgs/by-name/wi/wineasio/package.nix b/pkgs/by-name/wi/wineasio/package.nix
index 413ba8049e20..cbf080ac7106 100644
--- a/pkgs/by-name/wi/wineasio/package.nix
+++ b/pkgs/by-name/wi/wineasio/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libjack2,
   pkg-config,
-  wineWowPackages,
+  wineWow64Packages,
   pkgsi686Linux,
   python3,
   python3Packages,
@@ -53,7 +53,7 @@ multiStdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    wineWowPackages.stable
+    wineWow64Packages.stable
   ];
 
   buildInputs = [
@@ -63,7 +63,7 @@ multiStdenv.mkDerivation rec {
 
   dontConfigure = true;
 
-  makeFlags = [ "PREFIX=${wineWowPackages.stable}" ];
+  makeFlags = [ "PREFIX=${wineWow64Packages.stable}" ];
 
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/by-name/ya/yabridge/package.nix b/pkgs/by-name/ya/yabridge/package.nix
index 378e2231744e..0735d19ddfc5 100644
--- a/pkgs/by-name/ya/yabridge/package.nix
+++ b/pkgs/by-name/ya/yabridge/package.nix
@@ -8,13 +8,13 @@
   meson,
   ninja,
   pkg-config,
-  wineWowPackages,
+  wineWow64Packages,
   libxcb,
   nix-update-script,
 }:
 
 let
-  wine = wineWowPackages.yabridge;
+  wine = wineWow64Packages.yabridge;
 
   # Derived from subprojects/asio.wrap
   asio = fetchFromGitHub {
diff --git a/pkgs/by-name/ya/yabridgectl/package.nix b/pkgs/by-name/ya/yabridgectl/package.nix
index 53ee5714dc87..00ec166df7df 100644
--- a/pkgs/by-name/ya/yabridgectl/package.nix
+++ b/pkgs/by-name/ya/yabridgectl/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   yabridge,
   makeWrapper,
-  wineWowPackages,
+  wineWow64Packages,
 }:
 
 rustPlatform.buildRustPackage {
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage {
     wrapProgram "$out/bin/yabridgectl" \
       --prefix PATH : ${
         lib.makeBinPath [
-          wineWowPackages.yabridge # winedump
+          wineWow64Packages.yabridge # winedump
         ]
       }
   '';
