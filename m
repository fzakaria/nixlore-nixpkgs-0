From: "Alexander Sergeev" <etc9053@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-wide: replace `aarch64-darwin` with `lib.platforms.darwin`
Date: Fri, 13 Nov 2026 15:31:05 +0000
Message-ID: <587726.patch.966bcd42c015@nixpkgs.nixlore.dev>
In-Reply-To: <587726@nixpkgs.nixlore.dev>
References: <587726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587726/commits/966bcd42c01528a3410ef174f8956477a325ca90
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Copilot SDK in VS Code (GPT-6 Luna)
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/by-name/al/alcove/package.nix                    | 2 +-
 pkgs/by-name/ar/argagg/package.nix                    | 2 +-
 pkgs/by-name/au/auge/package.nix                      | 2 +-
 pkgs/by-name/ba/battery-toolkit/package.nix           | 2 +-
 pkgs/by-name/bl/blast/package.nix                     | 2 +-
 pkgs/by-name/cl/claude-usage-tracker/package.nix      | 2 +-
 pkgs/by-name/co/container/package.nix                 | 2 +-
 pkgs/by-name/em/empire-compiler/package.nix           | 2 +-
 pkgs/by-name/gh/ghdl/package.nix                      | 2 +-
 pkgs/by-name/hy/hygg/package.nix                      | 2 +-
 pkgs/by-name/kr/krunkit/boot-test.nix                 | 2 +-
 pkgs/by-name/kr/krunkit/package.nix                   | 2 +-
 pkgs/by-name/la/last/package.nix                      | 2 +-
 pkgs/by-name/li/libkrun-efi/package.nix               | 2 +-
 pkgs/by-name/lo/localsend/darwin.nix                  | 2 +-
 pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix    | 2 +-
 pkgs/by-name/m1/m1ddc/package.nix                     | 2 +-
 pkgs/by-name/ma/macmon/package.nix                    | 2 +-
 pkgs/by-name/ma/macpm/package.nix                     | 2 +-
 pkgs/by-name/ma/mactop/package.nix                    | 2 +-
 pkgs/by-name/mi/microfetch/package.nix                | 2 +-
 pkgs/by-name/mi/mistral-rs/package.nix                | 2 +-
 pkgs/by-name/mo/monero-cli/package.nix                | 2 +-
 pkgs/by-name/nu/numr/package.nix                      | 2 +-
 pkgs/by-name/om/omniwm/package.nix                    | 2 +-
 pkgs/by-name/or/orion-browser/package.nix             | 2 +-
 pkgs/by-name/pi/pixieditor/package.nix                | 2 +-
 pkgs/by-name/po/powertop-macos/package.nix            | 2 +-
 pkgs/by-name/pr/proxyman/darwin.nix                   | 3 ++-
 pkgs/by-name/sa/sage/sage.nix                         | 2 +-
 pkgs/by-name/so/softnet/package.nix                   | 2 +-
 pkgs/by-name/um/umoria/package.nix                    | 2 +-
 pkgs/by-name/vz/vzvm/package.nix                      | 2 +-
 pkgs/by-name/wh/whatcable/package.nix                 | 2 +-
 pkgs/by-name/wi/winbox4/build-from-dmg.nix            | 3 ++-
 pkgs/development/compilers/fpc/lazarus.nix            | 2 +-
 pkgs/development/haskell-modules/hackage-packages.nix | 2 +-
 pkgs/development/python-modules/mlx/bin.nix           | 2 +-
 pkgs/development/python-modules/mlx/metal.nix         | 2 +-
 pkgs/development/python-modules/warp-lang/default.nix | 2 +-
 pkgs/tools/security/pinentry/default.nix              | 2 +-
 41 files changed, 43 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/al/alcove/package.nix b/pkgs/by-name/al/alcove/package.nix
index 7d513d618cef..dbec66569c42 100644
--- a/pkgs/by-name/al/alcove/package.nix
+++ b/pkgs/by-name/al/alcove/package.nix
@@ -39,7 +39,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     changelog = "https://github.com/henrikruscon/alcove-releases/releases/tag/${finalAttrs.version}";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ delafthi ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/ar/argagg/package.nix b/pkgs/by-name/ar/argagg/package.nix
index b2fb86525cb1..dd704fcf81b3 100644
--- a/pkgs/by-name/ar/argagg/package.nix
+++ b/pkgs/by-name/ar/argagg/package.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.all;
-    badPlatforms = [ "aarch64-darwin" ];
+    badPlatforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/au/auge/package.nix b/pkgs/by-name/au/auge/package.nix
index fdd1d1f07acc..a848fa2f4a38 100644
--- a/pkgs/by-name/au/auge/package.nix
+++ b/pkgs/by-name/au/auge/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/Arthur-Ficial/auge/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Br1ght0ne ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     mainProgram = "auge";
     sourceProvenance = [
       lib.sourceTypes.binaryNativeCode
diff --git a/pkgs/by-name/ba/battery-toolkit/package.nix b/pkgs/by-name/ba/battery-toolkit/package.nix
index 3c459bf76217..0d6f1edb9177 100644
--- a/pkgs/by-name/ba/battery-toolkit/package.nix
+++ b/pkgs/by-name/ba/battery-toolkit/package.nix
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     changelog = "https://github.com/mhaeuser/Battery-Toolkit/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ shgew ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/bl/blast/package.nix b/pkgs/by-name/bl/blast/package.nix
index 32480e38aac6..3d9173847231 100644
--- a/pkgs/by-name/bl/blast/package.nix
+++ b/pkgs/by-name/bl/blast/package.nix
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://blast.ncbi.nlm.nih.gov/Blast.cgi";
     license = lib.licenses.publicDomain;
 
-    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       luispedro
       mulatta
diff --git a/pkgs/by-name/cl/claude-usage-tracker/package.nix b/pkgs/by-name/cl/claude-usage-tracker/package.nix
index 4e9bee821352..da147f355055 100644
--- a/pkgs/by-name/cl/claude-usage-tracker/package.nix
+++ b/pkgs/by-name/cl/claude-usage-tracker/package.nix
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/hamed-elfayome/Claude-Usage-Tracker";
     changelog = "https://github.com/hamed-elfayome/Claude-Usage-Tracker/releases/tag/v${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ myzel394 ];
   };
diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index b9abb47b07dd..a31bfc79f738 100644
--- a/pkgs/by-name/co/container/package.nix
+++ b/pkgs/by-name/co/container/package.nix
@@ -136,6 +136,6 @@ stdenv.mkDerivation (finalAttrs: {
       xiaoxiangmoe
       Br1ght0ne
     ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/em/empire-compiler/package.nix b/pkgs/by-name/em/empire-compiler/package.nix
index 0d8d8f9ab220..c1eeb72107ff 100644
--- a/pkgs/by-name/em/empire-compiler/package.nix
+++ b/pkgs/by-name/em/empire-compiler/package.nix
@@ -36,7 +36,7 @@ buildDotnetModule (finalAttrs: {
   meta = {
     homepage = "https://github.com/BC-SECURITY/Empire-Compiler";
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     description = "C# Compiler for Empire";
     maintainers = with lib.maintainers; [
       fzakaria
diff --git a/pkgs/by-name/gh/ghdl/package.nix b/pkgs/by-name/gh/ghdl/package.nix
index b56327e67e8b..c0d8e6431db0 100644
--- a/pkgs/by-name/gh/ghdl/package.nix
+++ b/pkgs/by-name/gh/ghdl/package.nix
@@ -152,6 +152,6 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
     ]
     ++ lib.optionals (backendIsLLVM || backendIsLLVMJit || backendIsGCC) [ "aarch64-linux" ]
-    ++ lib.optionals (backendIsLLVM || backendIsLLVMJit) [ "aarch64-darwin" ];
+    ++ lib.optionals (backendIsLLVM || backendIsLLVMJit) lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/hy/hygg/package.nix b/pkgs/by-name/hy/hygg/package.nix
index a3ea7a61b086..b858f4f4208d 100644
--- a/pkgs/by-name/hy/hygg/package.nix
+++ b/pkgs/by-name/hy/hygg/package.nix
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://terminaltrove.com/hygg";
     downloadPage = "https://github.com/kruseio/hygg";
     license = lib.licenses.agpl3Only;
-    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = [ lib.maintainers.FKouhai ];
   };
 })
diff --git a/pkgs/by-name/kr/krunkit/boot-test.nix b/pkgs/by-name/kr/krunkit/boot-test.nix
index 4278b41539d2..5e7296790434 100644
--- a/pkgs/by-name/kr/krunkit/boot-test.nix
+++ b/pkgs/by-name/kr/krunkit/boot-test.nix
@@ -69,7 +69,7 @@ runCommand "krunkit-nixos-boot-test"
   {
     requiredSystemFeatures = [ "apple-virt" ];
 
-    meta.platforms = [ "aarch64-darwin" ];
+    meta.platforms = lib.platforms.darwin;
   }
   ''
     image=${image}/krunkit-nixos.img
diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
index 9fb76e9fdef8..57b1f3715323 100644
--- a/pkgs/by-name/kr/krunkit/package.nix
+++ b/pkgs/by-name/kr/krunkit/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Launch configurable virtual machines with libkrun";
     homepage = "https://github.com/libkrun/krunkit";
     license = lib.licenses.asl20;
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ quinneden ];
   };
 })
diff --git a/pkgs/by-name/la/last/package.nix b/pkgs/by-name/la/last/package.nix
index ffcd0b285b8d..57d8834c7c47 100644
--- a/pkgs/by-name/la/last/package.nix
+++ b/pkgs/by-name/la/last/package.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/mcfrith/last";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ jbedo ];
-    platforms = lib.platforms.x86_64 ++ [ "aarch64-darwin" ];
+    platforms = lib.platforms.x86_64 ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
index 0e5a71d35063..01e4e65577d4 100644
--- a/pkgs/by-name/li/libkrun-efi/package.nix
+++ b/pkgs/by-name/li/libkrun-efi/package.nix
@@ -146,6 +146,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/containers/libkrun";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ quinneden ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/lo/localsend/darwin.nix b/pkgs/by-name/lo/localsend/darwin.nix
index 63ad33468501..aceeaa3e0d9c 100644
--- a/pkgs/by-name/lo/localsend/darwin.nix
+++ b/pkgs/by-name/lo/localsend/darwin.nix
@@ -43,6 +43,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = meta // {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     mainProgram = "localsend";
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix b/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix
index ca09b2893b61..a7cbfe352423 100644
--- a/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix
+++ b/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = metaCommon // {
-    platforms = if isAarch64 then [ "aarch64-darwin" ] else lib.platforms.darwin;
+    platforms = lib.platforms.darwin;
     mainProgram = "losslesscut";
   };
 }
diff --git a/pkgs/by-name/m1/m1ddc/package.nix b/pkgs/by-name/m1/m1ddc/package.nix
index f9f39a68b660..092e7aea0ff4 100644
--- a/pkgs/by-name/m1/m1ddc/package.nix
+++ b/pkgs/by-name/m1/m1ddc/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "m1ddc";
     maintainers = [ lib.maintainers.amarshall ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/ma/macmon/package.nix b/pkgs/by-name/ma/macmon/package.nix
index 991e6914b007..6da0ae4ef5ea 100644
--- a/pkgs/by-name/ma/macmon/package.nix
+++ b/pkgs/by-name/ma/macmon/package.nix
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Sudoless performance monitoring for Apple Silicon processors";
     homepage = "https://github.com/vladkens/macmon";
     changelog = "https://github.com/vladkens/macmon/releases/tag/${finalAttrs.src.tag}";
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ schrobingus ];
     mainProgram = "macmon";
diff --git a/pkgs/by-name/ma/macpm/package.nix b/pkgs/by-name/ma/macpm/package.nix
index ec4d36618bd9..52207f11c8cc 100644
--- a/pkgs/by-name/ma/macpm/package.nix
+++ b/pkgs/by-name/ma/macpm/package.nix
@@ -41,7 +41,7 @@ python3Packages.buildPythonApplication {
     description = "Perf monitoring CLI tool for Apple Silicon; previously named 'asitop'";
     homepage = "https://github.com/visualcjy/macpm";
     mainProgram = "macpm";
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       juliusrickert
diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
index 8886e48b5d87..f0f15c848041 100644
--- a/pkgs/by-name/ma/mactop/package.nix
+++ b/pkgs/by-name/ma/mactop/package.nix
@@ -40,6 +40,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
     mainProgram = "mactop";
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
   };
 }
diff --git a/pkgs/by-name/mi/microfetch/package.nix b/pkgs/by-name/mi/microfetch/package.nix
index 6ce77db31bfe..a181843ccb22 100644
--- a/pkgs/by-name/mi/microfetch/package.nix
+++ b/pkgs/by-name/mi/microfetch/package.nix
@@ -33,6 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       NotAShelf
     ];
     mainProgram = "microfetch";
-    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
index 495faa072e20..b976685e5deb 100644
--- a/pkgs/by-name/mi/mistral-rs/package.nix
+++ b/pkgs/by-name/mi/mistral-rs/package.nix
@@ -280,7 +280,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       if cudaSupport then
         lib.platforms.linux
       else if metalSupport then
-        [ "aarch64-darwin" ]
+        lib.platforms.darwin
       else if mklSupport then
         [ "x86_64-linux" ]
       else
diff --git a/pkgs/by-name/mo/monero-cli/package.nix b/pkgs/by-name/mo/monero-cli/package.nix
index e83582c769d9..310944a8833b 100644
--- a/pkgs/by-name/mo/monero-cli/package.nix
+++ b/pkgs/by-name/mo/monero-cli/package.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
     # segfaults on start after entering the wallet password, when built in release mode.
     # Building the same revision in debug mode to root-cause the above problem doesn't work
     # because of https://github.com/monero-project/monero/issues/9486
-    badPlatforms = [ "aarch64-darwin" ];
+    badPlatforms = lib.platforms.darwin;
 
     maintainers = with lib.maintainers; [
       pmw
diff --git a/pkgs/by-name/nu/numr/package.nix b/pkgs/by-name/nu/numr/package.nix
index 86f13e659a3d..d6e794b035e6 100644
--- a/pkgs/by-name/nu/numr/package.nix
+++ b/pkgs/by-name/nu/numr/package.nix
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
-    badPlatforms = [ "aarch64-darwin" ];
+    badPlatforms = lib.platforms.darwin;
     # the crate `...` requires panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
     broken = stdenv.hostPlatform.isAarch64;
     mainProgram = "numr";
diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
index 57a2d273772c..5a051f095557 100644
--- a/pkgs/by-name/om/omniwm/package.nix
+++ b/pkgs/by-name/om/omniwm/package.nix
@@ -49,7 +49,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/OmniNull/OmniWM";
     license = lib.licenses.gpl2Only;
     mainProgram = "OmniWM";
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       mmfallacy
       samiser
diff --git a/pkgs/by-name/or/orion-browser/package.nix b/pkgs/by-name/or/orion-browser/package.nix
index 0a6bf469d4c4..ecc7b77d0c4b 100644
--- a/pkgs/by-name/or/orion-browser/package.nix
+++ b/pkgs/by-name/or/orion-browser/package.nix
@@ -46,7 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.unfree;
     mainProgram = "orion";
     maintainers = with lib.maintainers; [ pradyuman ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index 9501e73b7d21..bf73c99cf708 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -185,6 +185,6 @@ buildDotnetModule (finalAttrs: {
       "aarch64-darwin"
     ];
     # Temporary disable until the missing DeviceId.Mac missing dependecy get's solved
-    badPlatforms = [ "aarch64-darwin" ];
+    badPlatforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/po/powertop-macos/package.nix b/pkgs/by-name/po/powertop-macos/package.nix
index bbad222196af..76a70b8b3852 100644
--- a/pkgs/by-name/po/powertop-macos/package.nix
+++ b/pkgs/by-name/po/powertop-macos/package.nix
@@ -55,7 +55,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mnixry ];
     mainProgram = "powertop-macos";
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/pr/proxyman/darwin.nix b/pkgs/by-name/pr/proxyman/darwin.nix
index 8a2ed540f185..7d8900673ef7 100644
--- a/pkgs/by-name/pr/proxyman/darwin.nix
+++ b/pkgs/by-name/pr/proxyman/darwin.nix
@@ -1,5 +1,6 @@
 {
   stdenvNoCC,
+  lib,
   fetchurl,
   _7zz,
   makeWrapper,
@@ -43,6 +44,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = meta // {
     changelog = "https://proxyman.com/changelog";
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/sa/sage/sage.nix b/pkgs/by-name/sa/sage/sage.nix
index 4b7bed5b74a3..05c52b6b65c2 100644
--- a/pkgs/by-name/sa/sage/sage.nix
+++ b/pkgs/by-name/sa/sage/sage.nix
@@ -64,6 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.sagemath.org";
     license = lib.licenses.gpl2Plus;
     teams = [ lib.teams.sage ];
-    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/so/softnet/package.nix b/pkgs/by-name/so/softnet/package.nix
index afbb3f1258ca..878bab57da23 100644
--- a/pkgs/by-name/so/softnet/package.nix
+++ b/pkgs/by-name/so/softnet/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/openai/softnet";
     license = lib.licenses.fsl11Asl20;
     maintainers = with lib.maintainers; [ emilytrau ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     # Source build will be possible after darwin SDK 12.0 bump
     # https://github.com/NixOS/nixpkgs/pull/229210
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/um/umoria/package.nix b/pkgs/by-name/um/umoria/package.nix
index dd00c66074ef..c92676a8972a 100644
--- a/pkgs/by-name/um/umoria/package.nix
+++ b/pkgs/by-name/um/umoria/package.nix
@@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
       language by James E. Wilson in 1988, and released a Umoria.
     '';
     platforms = lib.platforms.unix;
-    badPlatforms = [ "aarch64-darwin" ];
+    badPlatforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       aciceri
       kenran
diff --git a/pkgs/by-name/vz/vzvm/package.nix b/pkgs/by-name/vz/vzvm/package.nix
index b08409ea921a..2b86cd4b5f2b 100644
--- a/pkgs/by-name/vz/vzvm/package.nix
+++ b/pkgs/by-name/vz/vzvm/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/applicative-systems/vzvm";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tfc ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     mainProgram = "vzvm";
   };
diff --git a/pkgs/by-name/wh/whatcable/package.nix b/pkgs/by-name/wh/whatcable/package.nix
index ec74171916b2..625d20373f7f 100644
--- a/pkgs/by-name/wh/whatcable/package.nix
+++ b/pkgs/by-name/wh/whatcable/package.nix
@@ -51,7 +51,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tyceherrman ];
     mainProgram = "whatcable";
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/wi/winbox4/build-from-dmg.nix b/pkgs/by-name/wi/winbox4/build-from-dmg.nix
index cccdbacca1b2..778b04c3615f 100644
--- a/pkgs/by-name/wi/winbox4/build-from-dmg.nix
+++ b/pkgs/by-name/wi/winbox4/build-from-dmg.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   pname,
   version,
   hash,
@@ -32,6 +33,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = metaCommon // {
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index 8a1aa14c48d9..6f9a9809be7e 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -165,6 +165,6 @@ stdenv.mkDerivation {
     homepage = "https://www.lazarus.freepascal.org";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 0ac94ab08cc0..f9c2e41bb8ba 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -756807,7 +756807,7 @@ self: {
       executableHaskellDepends = [ base ];
       description = "Access GPIO pins on Raspberry Pi via wiringPi library";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "aarch64-darwin" ];
+      badPlatforms = lib.platforms.darwin;
     }
   ) { };
 
diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
index 45637dd8518a..38e6f89f2bc5 100644
--- a/pkgs/development/python-modules/mlx/bin.nix
+++ b/pkgs/development/python-modules/mlx/bin.nix
@@ -97,6 +97,6 @@ buildPythonPackage (finalAttrs: {
       kinnrai
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/development/python-modules/mlx/metal.nix b/pkgs/development/python-modules/mlx/metal.nix
index b2c30ad40435..351c8b46fed8 100644
--- a/pkgs/development/python-modules/mlx/metal.nix
+++ b/pkgs/development/python-modules/mlx/metal.nix
@@ -48,6 +48,6 @@ buildPythonPackage rec {
       kinnrai
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
   };
 }
diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 034ffcd1e811..98595b089bac 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -338,7 +338,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     homepage = "https://github.com/NVIDIA/warp";
     changelog = "https://github.com/NVIDIA/warp/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ yzx9 ];
   };
 })
diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index 4d3c358c1883..58c90428f964 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -121,7 +121,7 @@ let
           if lib.elem "gnome3" buildFlavors then
             lib.platforms.linux
           else if (lib.elem "qt5" buildFlavors || lib.elem "qt" buildFlavors) then
-            (lib.remove "aarch64-darwin" lib.platforms.all)
+            (lib.subtractLists lib.platforms.darwin lib.platforms.all)
           else
             lib.platforms.all;
         longDescription = ''
