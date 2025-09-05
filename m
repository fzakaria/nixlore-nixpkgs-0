From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: refactor meta section
Date: Fri, 05 Sep 2025 18:47:51 +0000
Message-ID: <440490.patch.469484dbee40@nixpkgs.nixlore.dev>
In-Reply-To: <440490@nixpkgs.nixlore.dev>
References: <440490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440490/commits/469484dbee40fc0af88884dbabfda65db116f4ec
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adementary-theme/package.nix         |  8 ++++----
 pkgs/by-name/ad/adenum/package.nix                   |  6 +++---
 pkgs/by-name/ad/adguardian/package.nix               |  6 +++---
 pkgs/by-name/ad/adidnsdump/package.nix               |  6 +++---
 pkgs/by-name/ad/adif-multitool/package.nix           |  6 +++---
 pkgs/by-name/ad/adl/package.nix                      |  8 ++++----
 pkgs/by-name/ad/adminerevo/package.nix               |  8 ++++----
 pkgs/by-name/ad/adolc/package.nix                    |  6 +++---
 pkgs/by-name/ad/adslib/package.nix                   |  6 +++---
 .../by-name/ad/adwaita-icon-theme-legacy/package.nix |  8 ++++----
 pkgs/by-name/ae/aemu/package.nix                     |  6 +++---
 pkgs/by-name/ae/aeolus-stops/package.nix             |  8 ++++----
 pkgs/by-name/ae/aeron-cpp/package.nix                | 12 ++++++------
 pkgs/by-name/ae/aeron/package.nix                    | 12 ++++++------
 pkgs/by-name/ae/aescrypt/package.nix                 |  8 ++++----
 pkgs/by-name/ae/aesfix/package.nix                   |  4 ++--
 pkgs/by-name/ae/aeskeyfind/package.nix               |  6 +++---
 pkgs/by-name/ae/aether-lv2/package.nix               |  8 ++++----
 .../af/afterglow-cursors-recolored/package.nix       |  8 ++++----
 pkgs/by-name/ag/agave/package.nix                    |  8 ++++----
 pkgs/by-name/ag/agdsn-zsh-config/package.nix         |  8 ++++----
 pkgs/by-name/ag/age-plugin-1p/package.nix            |  8 ++++----
 pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix    |  6 +++---
 pkgs/by-name/ag/age-plugin-ledger/package.nix        |  6 +++---
 pkgs/by-name/ag/age-plugin-tpm/package.nix           |  8 ++++----
 pkgs/by-name/ag/age-plugin-yubikey/package.nix       |  6 +++---
 pkgs/by-name/ag/age/package.nix                      |  6 +++---
 pkgs/by-name/ag/agedu/package.nix                    |  8 ++++----
 pkgs/by-name/ag/agenda/package.nix                   | 10 +++++-----
 pkgs/by-name/ag/agkozak-zsh-prompt/package.nix       |  8 ++++----
 pkgs/by-name/ag/agnos/package.nix                    |  6 +++---
 pkgs/by-name/ag/agola/package.nix                    |  6 +++---
 pkgs/by-name/ah/ahoviewer/package.nix                |  8 ++++----
 pkgs/by-name/ai/aiac/package.nix                     |  6 +++---
 pkgs/by-name/ai/aileron/package.nix                  |  8 ++++----
 pkgs/by-name/ai/air/package.nix                      |  6 +++---
 pkgs/by-name/ai/airbuddy/package.nix                 | 10 +++++-----
 pkgs/by-name/ai/airshipper/package.nix               |  6 +++---
 pkgs/by-name/al/alsa-lib-with-plugins/package.nix    |  4 ++--
 pkgs/by-name/al/alsa-oss/package.nix                 |  6 +++---
 pkgs/by-name/al/alsa-scarlett-gui/package.nix        |  8 ++++----
 pkgs/by-name/al/alsa-topology-conf/package.nix       |  8 ++++----
 pkgs/by-name/al/alsaequal/package.nix                |  6 +++---
 pkgs/by-name/al/altair/package.nix                   |  6 +++---
 pkgs/by-name/al/altdns/package.nix                   |  6 +++---
 pkgs/by-name/al/altermime/package.nix                |  6 +++---
 pkgs/by-name/al/althttpd/package.nix                 |  8 ++++----
 pkgs/by-name/al/altserver-linux/package.nix          | 10 +++++-----
 pkgs/by-name/al/alttab/package.nix                   |  8 ++++----
 pkgs/by-name/al/alttpr-opentracker/package.nix       |  8 ++++----
 pkgs/by-name/al/alure/package.nix                    |  6 +++---
 pkgs/by-name/al/alure2/package.nix                   |  8 ++++----
 pkgs/by-name/am/am2rlauncher/package.nix             |  8 ++++----
 .../am/amazon-ecr-credential-helper/package.nix      |  6 +++---
 pkgs/by-name/am/amazon-ecs-cli/package.nix           |  8 ++++----
 55 files changed, 199 insertions(+), 199 deletions(-)

diff --git a/pkgs/by-name/ad/adementary-theme/package.nix b/pkgs/by-name/ad/adementary-theme/package.nix
index 9c844a14655f..6f6246b4c963 100644
--- a/pkgs/by-name/ad/adementary-theme/package.nix
+++ b/pkgs/by-name/ad/adementary-theme/package.nix
@@ -32,11 +32,11 @@ stdenv.mkDerivation rec {
     ./install.sh -d $out/share/themes
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Adwaita-based GTK theme with design influence from elementary OS and Vertex GTK theme";
     homepage = "https://github.com/hrdwrrsk/adementary-theme";
-    license = licenses.gpl3;
-    maintainers = [ ];
-    platforms = platforms.linux;
+    license = with lib.licenses; [ gpl3 ];
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ad/adenum/package.nix b/pkgs/by-name/ad/adenum/package.nix
index 64ecceca93b5..92d93f660d7d 100644
--- a/pkgs/by-name/ad/adenum/package.nix
+++ b/pkgs/by-name/ad/adenum/package.nix
@@ -42,11 +42,11 @@ python3.pkgs.buildPythonApplication {
   # Project has no tests
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Tool to find misconfiguration through LDAP";
     mainProgram = "adenum";
     homepage = "https://github.com/SecuProject/ADenum";
-    license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [ fab ];
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
diff --git a/pkgs/by-name/ad/adguardian/package.nix b/pkgs/by-name/ad/adguardian/package.nix
index 1e3331099c55..cd2b2661c866 100644
--- a/pkgs/by-name/ad/adguardian/package.nix
+++ b/pkgs/by-name/ad/adguardian/package.nix
@@ -17,11 +17,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-yPDysaslL/7N60eZ/hqZl5ZXIsof/pvlgHYfW1mIWtI=";
 
-  meta = with lib; {
+  meta = {
     description = "Terminal-based, real-time traffic monitoring and statistics for your AdGuard Home instance";
     mainProgram = "adguardian";
     homepage = "https://github.com/Lissy93/AdGuardian-Term";
-    license = licenses.mit;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
diff --git a/pkgs/by-name/ad/adidnsdump/package.nix b/pkgs/by-name/ad/adidnsdump/package.nix
index b935efd8552d..eef6373801e4 100644
--- a/pkgs/by-name/ad/adidnsdump/package.nix
+++ b/pkgs/by-name/ad/adidnsdump/package.nix
@@ -25,12 +25,12 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "adidnsdump" ];
 
-  meta = with lib; {
+  meta = {
     description = "Active Directory Integrated DNS dumping by any authenticated user";
     homepage = "https://github.com/dirkjanm/adidnsdump";
     changelog = "https://github.com/dirkjanm/adidnsdump/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "adidnsdump";
   };
 }
diff --git a/pkgs/by-name/ad/adif-multitool/package.nix b/pkgs/by-name/ad/adif-multitool/package.nix
index b2e8b0d65924..0e7aca6507ac 100644
--- a/pkgs/by-name/ad/adif-multitool/package.nix
+++ b/pkgs/by-name/ad/adif-multitool/package.nix
@@ -16,11 +16,11 @@ buildGoModule rec {
     hash = "sha256-qeAH8UTyEZn8As3wTjluONpjeT/5l9zicN5+8uwnbLo=";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Command-line program for working with ham logfiles";
     homepage = "https://github.com/flwyd/adif-multitool";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mafo ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ mafo ];
     mainProgram = "adifmt";
   };
 }
diff --git a/pkgs/by-name/ad/adl/package.nix b/pkgs/by-name/ad/adl/package.nix
index 220f092313a4..a25678da205e 100644
--- a/pkgs/by-name/ad/adl/package.nix
+++ b/pkgs/by-name/ad/adl/package.nix
@@ -44,12 +44,12 @@ stdenvNoCC.mkDerivation rec {
       --prefix PATH : ${lib.makeBinPath buildInputs}
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/RaitaroH/adl";
     description = "Popcorn anime scraper/downloader + trackma wrapper";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ weathercold ];
+    license = with lib.licenses; [ gpl3Only ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ weathercold ];
     mainProgram = "adl";
   };
 }
diff --git a/pkgs/by-name/ad/adminerevo/package.nix b/pkgs/by-name/ad/adminerevo/package.nix
index 0ed80d3a4c3c..950b646fdabc 100644
--- a/pkgs/by-name/ad/adminerevo/package.nix
+++ b/pkgs/by-name/ad/adminerevo/package.nix
@@ -62,14 +62,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Database management in a single PHP file";
     homepage = "https://docs.adminerevo.org";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20
       gpl2Only
     ];
-    maintainers = with maintainers; [ ];
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ad/adolc/package.nix b/pkgs/by-name/ad/adolc/package.nix
index d74245b104e7..5312d65d95e9 100644
--- a/pkgs/by-name/ad/adolc/package.nix
+++ b/pkgs/by-name/ad/adolc/package.nix
@@ -23,10 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
-  meta = with lib; {
+  meta = {
     description = "Automatic Differentiation of C/C++";
     homepage = "https://github.com/coin-or/ADOL-C";
-    maintainers = [ maintainers.bzizou ];
-    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ bzizou ];
+    license = lib.licenses.gpl2Plus;
   };
 })
diff --git a/pkgs/by-name/ad/adslib/package.nix b/pkgs/by-name/ad/adslib/package.nix
index aa039a0c99da..8c7849ed6344 100644
--- a/pkgs/by-name/ad/adslib/package.nix
+++ b/pkgs/by-name/ad/adslib/package.nix
@@ -20,10 +20,10 @@ stdenv.mkDerivation {
     cp adslib.so $out/lib/adslib.so
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Beckhoff protocol to communicate with TwinCAT devices";
     homepage = "https://github.com/stlehmann/ADS";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jamiemagee ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jamiemagee ];
   };
 }
diff --git a/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix b/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix
index e798acf99c7b..0b86e29f79c3 100644
--- a/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix
+++ b/pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix
@@ -29,12 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Fullcolor icon theme providing fallback for legacy apps";
     homepage = "https://gitlab.gnome.org/GNOME/adwaita-icon-theme-legacy";
     changelog = "https://gitlab.gnome.org/GNOME/adwaita-icon-theme-legacy/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
-    license = licenses.cc-by-sa-30;
-    teams = [ teams.gnome ];
-    platforms = platforms.all;
+    license = with lib.licenses; [ cc-by-sa-30 ];
+    teams = with lib.teams; [ gnome ];
+    platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ae/aemu/package.nix b/pkgs/by-name/ae/aemu/package.nix
index 910e5acae139..1db8ebbad7b3 100644
--- a/pkgs/by-name/ae/aemu/package.nix
+++ b/pkgs/by-name/ae/aemu/package.nix
@@ -29,13 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     # "-DENABLE_VKCEREAL_TESTS=OFF"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://android.googlesource.com/platform/hardware/google/aemu";
     description = "Android emulation utilities library";
-    maintainers = with maintainers; [ qyliss ];
+    maintainers = with lib.maintainers; [ qyliss ];
     # The BSD license comes from host-common/VpxFrameParser.cpp, which
     # incorporates some code from libvpx, which uses the 3-clause BSD license.
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20
       mit
       bsd3
diff --git a/pkgs/by-name/ae/aeolus-stops/package.nix b/pkgs/by-name/ae/aeolus-stops/package.nix
index ad53cee02e76..be45112058aa 100644
--- a/pkgs/by-name/ae/aeolus-stops/package.nix
+++ b/pkgs/by-name/ae/aeolus-stops/package.nix
@@ -27,12 +27,12 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Aeolus synthesizer instrument definitions";
     homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/aeolus/index.html";
-    license = licenses.lgpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = with lib.licenses; [ lgpl3 ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       nico202
       orivej
     ];
diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
index 4504ed3d2781..0eb49569e2d7 100644
--- a/pkgs/by-name/ae/aeron-cpp/package.nix
+++ b/pkgs/by-name/ae/aeron-cpp/package.nix
@@ -113,15 +113,15 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Aeron Messaging C++ Library";
     homepage = "https://aeron.io/";
-    license = licenses.asl20;
+    license = with lib.licenses; [ asl20 ];
     mainProgram = "aeronmd";
-    maintainers = [ maintainers.vaci ];
-    sourceProvenance = [
-      sourceTypes.fromSource
-      sourceTypes.binaryBytecode
+    maintainers = with lib.maintainers; [ vaci ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
     ];
   };
 }
diff --git a/pkgs/by-name/ae/aeron/package.nix b/pkgs/by-name/ae/aeron/package.nix
index e24a4db1c012..d256bfb165c7 100644
--- a/pkgs/by-name/ae/aeron/package.nix
+++ b/pkgs/by-name/ae/aeron/package.nix
@@ -119,14 +119,14 @@ stdenv.mkDerivation {
     jar = aeronAll.jar;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Low-latency messaging library";
     homepage = "https://aeron.io/";
-    license = licenses.asl20;
-    mainProgram = "${pname}-media-driver";
-    maintainers = [ maintainers.vaci ];
-    sourceProvenance = [
-      sourceTypes.binaryBytecode
+    license = with lib.licenses; [ asl20 ];
+    mainProgram = "aeron-media-driver";
+    maintainers = with lib.maintainers; [ vaci ];
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
     ];
   };
 }
diff --git a/pkgs/by-name/ae/aescrypt/package.nix b/pkgs/by-name/ae/aescrypt/package.nix
index 14cbc18efac5..ef66d14c66e6 100644
--- a/pkgs/by-name/ae/aescrypt/package.nix
+++ b/pkgs/by-name/ae/aescrypt/package.nix
@@ -29,15 +29,15 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libiconv ];
 
-  meta = with lib; {
+  meta = {
     description = "Encrypt files with Advanced Encryption Standard (AES)";
     homepage = "https://www.aescrypt.com/";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [
+    license = with lib.licenses; [ gpl2Only ];
+    maintainers = with lib.maintainers; [
       lovek323
       qknight
     ];
     platforms = lib.platforms.all;
-    hydraPlatforms = with platforms; unix;
+    hydraPlatforms = with lib.platforms; unix;
   };
 }
diff --git a/pkgs/by-name/ae/aesfix/package.nix b/pkgs/by-name/ae/aesfix/package.nix
index 4a48a5c553e5..b4df2a8a1e26 100644
--- a/pkgs/by-name/ae/aesfix/package.nix
+++ b/pkgs/by-name/ae/aesfix/package.nix
@@ -19,10 +19,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Correct bit errors in an AES key schedules";
     mainProgram = "aesfix";
     homepage = "https://citp.princeton.edu/our-work/memory/";
-    maintainers = with maintainers; [ fedx-sudo ];
+    maintainers = with lib.maintainers; [ fedx-sudo ];
   };
 }
diff --git a/pkgs/by-name/ae/aeskeyfind/package.nix b/pkgs/by-name/ae/aeskeyfind/package.nix
index 5a472b82e7b6..d3a8d57659c4 100644
--- a/pkgs/by-name/ae/aeskeyfind/package.nix
+++ b/pkgs/by-name/ae/aeskeyfind/package.nix
@@ -20,12 +20,12 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Locates 128-bit and 256-bit AES keys in a captured memory image";
     mainProgram = "aeskeyfind";
     homepage = "https://citp.princeton.edu/our-work/memory/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ fedx-sudo ];
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ fedx-sudo ];
   };
 
 }
diff --git a/pkgs/by-name/ae/aether-lv2/package.nix b/pkgs/by-name/ae/aether-lv2/package.nix
index b2b998e778c1..11f1c8651ee3 100644
--- a/pkgs/by-name/ae/aether-lv2/package.nix
+++ b/pkgs/by-name/ae/aether-lv2/package.nix
@@ -43,11 +43,11 @@ stdenv.mkDerivation rec {
     cp -r aether.lv2 $out/lib/lv2
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://dougal-s.github.io/Aether/";
     description = "Algorithmic reverb LV2 based on Cloudseed";
-    maintainers = [ maintainers.magnetophon ];
-    platforms = platforms.linux;
-    license = licenses.mit;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [ mit ];
   };
 }
diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
index 94f8460645fe..1e01f775625d 100644
--- a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
+++ b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
@@ -133,11 +133,11 @@ lib.checkListOfEnum "${pname}: theme variants" availableThemeVariants themeVaria
         runHook postInstall
       '';
 
-    meta = with lib; {
+    meta = {
       description = "Recoloring of the Afterglow Cursors x-cursor theme";
       homepage = "https://github.com/TeddyBearKilla/Afterglow-Cursors-Recolored";
-      maintainers = with maintainers; [ d3vil0p3r ];
-      platforms = platforms.all;
-      license = licenses.gpl3Plus;
+      maintainers = with lib.maintainers; [ d3vil0p3r ];
+      platforms = lib.platforms.all;
+      license = with lib.licenses; [ gpl3Plus ];
     };
   }
diff --git a/pkgs/by-name/ag/agave/package.nix b/pkgs/by-name/ag/agave/package.nix
index e0fb5f0e508b..4a6289dc573d 100644
--- a/pkgs/by-name/ag/agave/package.nix
+++ b/pkgs/by-name/ag/agave/package.nix
@@ -33,11 +33,11 @@ stdenv.mkDerivation {
     install -D $srcs -t $out/share/fonts/truetype/
   '';
 
-  meta = with lib; {
+  meta = {
     description = "TrueType monospaced typeface designed for X environments";
     homepage = "https://b.agaric.net/page/agave";
-    license = licenses.mit;
-    maintainers = [ ];
-    platforms = platforms.all;
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/ag/agdsn-zsh-config/package.nix b/pkgs/by-name/ag/agdsn-zsh-config/package.nix
index f7ee3274653b..fe78ebe1a5d0 100644
--- a/pkgs/by-name/ag/agdsn-zsh-config/package.nix
+++ b/pkgs/by-name/ag/agdsn-zsh-config/package.nix
@@ -28,11 +28,11 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Modified version of the Grml Zsh configuration specialised for the needs of system administration";
     homepage = "https://github.com/agdsn/agdsn-zsh-config";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ fugi ];
+    license = with lib.licenses; [ gpl2Plus ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ fugi ];
   };
 }
diff --git a/pkgs/by-name/ag/age-plugin-1p/package.nix b/pkgs/by-name/ag/age-plugin-1p/package.nix
index 453c3752cbdf..a66619004069 100644
--- a/pkgs/by-name/ag/age-plugin-1p/package.nix
+++ b/pkgs/by-name/ag/age-plugin-1p/package.nix
@@ -22,12 +22,12 @@ buildGoModule rec {
     "-w"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Use SSH keys from 1Password with age";
     mainProgram = "age-plugin-1p";
     homepage = "https://github.com/Enzime/age-plugin-1p";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ Enzime ];
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ Enzime ];
   };
 }
diff --git a/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix b/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix
index 979f359e6654..c8f98e653e40 100644
--- a/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix
+++ b/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix
@@ -45,11 +45,11 @@ buildGoModule rec {
 
   postConfigure = lib.optional stdenv.hostPlatform.isDarwin darwin_configure;
 
-  meta = with lib; {
+  meta = {
     description = "Age plugin to encrypt files with fido2 tokens using the hmac-secret extension and non-discoverable credentials";
     homepage = "https://github.com/olastor/age-plugin-fido2-hmac/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ matthewcroughan ];
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ matthewcroughan ];
     mainProgram = "age-plugin-fido2-hmac";
   };
 }
diff --git a/pkgs/by-name/ag/age-plugin-ledger/package.nix b/pkgs/by-name/ag/age-plugin-ledger/package.nix
index 1afa912b7135..117028549f56 100644
--- a/pkgs/by-name/ag/age-plugin-ledger/package.nix
+++ b/pkgs/by-name/ag/age-plugin-ledger/package.nix
@@ -34,14 +34,14 @@ rustPlatform.buildRustPackage rec {
     rage
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Ledger Nano plugin for age";
     mainProgram = "age-plugin-ledger";
     homepage = "https://github.com/Ledger-Donjon/age-plugin-ledger";
-    license = with licenses; [
+    license = with lib.licenses; [
       mit
       asl20
     ];
-    maintainers = with maintainers; [ erdnaxe ];
+    maintainers = with lib.maintainers; [ erdnaxe ];
   };
 }
diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
index 73437e75bd37..fdc78332a49a 100644
--- a/pkgs/by-name/ag/age-plugin-tpm/package.nix
+++ b/pkgs/by-name/ag/age-plugin-tpm/package.nix
@@ -43,13 +43,13 @@ buildGoModule rec {
     decrypt = nixosTests.age-plugin-tpm-decrypt;
   };
 
-  meta = with lib; {
+  meta = {
     description = "TPM 2.0 plugin for age (This software is experimental, use it at your own risk)";
     mainProgram = "age-plugin-tpm";
     homepage = "https://github.com/Foxboron/age-plugin-tpm";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
       kranzes
       sgo
     ];
diff --git a/pkgs/by-name/ag/age-plugin-yubikey/package.nix b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
index 9a2d46fcc282..213f613fe615 100644
--- a/pkgs/by-name/ag/age-plugin-yubikey/package.nix
+++ b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
@@ -30,16 +30,16 @@ rustPlatform.buildRustPackage rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ];
 
-  meta = with lib; {
+  meta = {
     description = "YubiKey plugin for age";
     mainProgram = "age-plugin-yubikey";
     homepage = "https://github.com/str4d/age-plugin-yubikey";
     changelog = "https://github.com/str4d/age-plugin-yubikey/blob/${src.rev}/CHANGELOG.md";
-    license = with licenses; [
+    license = with lib.licenses; [
       mit
       asl20
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       kranzes
       vtuan10
       adamcstephens
diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index 2a36745377b6..3ec081c7af45 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -82,12 +82,12 @@ buildGoModule (final: {
           --prefix PATH : "${lib.makeBinPath (filter final.passthru.plugins)}"
       '';
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/FiloSottile/age/releases/tag/v${final.version}";
     homepage = "https://age-encryption.org/";
     description = "Modern encryption tool with small explicit keys";
-    license = licenses.bsd3;
+    license = with lib.licenses; [ bsd3 ];
     mainProgram = "age";
-    maintainers = with maintainers; [ tazjin ];
+    maintainers = with lib.maintainers; [ tazjin ];
   };
 })
diff --git a/pkgs/by-name/ag/agedu/package.nix b/pkgs/by-name/ag/agedu/package.nix
index 24509c5e0030..d633dd2663a4 100644
--- a/pkgs/by-name/ag/agedu/package.nix
+++ b/pkgs/by-name/ag/agedu/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
     halibut
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Unix utility for tracking down wasted disk space";
     longDescription = ''
       Most Unix file systems, in their default mode, helpfully record when a
@@ -39,9 +39,9 @@ stdenv.mkDerivation {
       you haven't used them since a long time.
     '';
     homepage = "https://www.chiark.greenend.org.uk/~sgtatham/agedu/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ symphorien ];
-    platforms = platforms.unix;
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ symphorien ];
+    platforms = lib.platforms.unix;
     mainProgram = "agedu";
   };
 }
diff --git a/pkgs/by-name/ag/agenda/package.nix b/pkgs/by-name/ag/agenda/package.nix
index 4fd92b8e78d3..3fc37e1b6e72 100644
--- a/pkgs/by-name/ag/agenda/package.nix
+++ b/pkgs/by-name/ag/agenda/package.nix
@@ -49,13 +49,13 @@ stdenv.mkDerivation rec {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Simple, fast, no-nonsense to-do (task) list designed for elementary OS";
     homepage = "https://github.com/dahenson/agenda";
-    maintainers = with maintainers; [ xiorcale ];
-    teams = [ teams.pantheon ];
-    platforms = platforms.linux;
-    license = licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ xiorcale ];
+    teams = [ lib.teams.pantheon ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "com.github.dahenson.agenda";
   };
 }
diff --git a/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix b/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix
index e9ff9c886a75..31d5f5e6da8b 100644
--- a/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix
+++ b/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix
@@ -26,11 +26,11 @@ stdenvNoCC.mkDerivation rec {
     cp -r -- lib/*.zsh agkozak-zsh-prompt.plugin.zsh prompt_agkozak-zsh-prompt_setup "$plugindir"/
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Fast, asynchronous Zsh prompt";
     homepage = "https://github.com/agkozak/agkozak-zsh-prompt";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ ambroisie ];
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ambroisie ];
   };
 }
diff --git a/pkgs/by-name/ag/agnos/package.nix b/pkgs/by-name/ag/agnos/package.nix
index f30a0a10d836..a17d7b937b1b 100644
--- a/pkgs/by-name/ag/agnos/package.nix
+++ b/pkgs/by-name/ag/agnos/package.nix
@@ -22,11 +22,11 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ openssl ];
   nativeBuildInputs = [ pkg-config ];
 
-  meta = with lib; {
+  meta = {
     description = "Obtains certificates from Let's Encrypt using DNS-01 without the need for API access to the DNS provider";
     homepage = "https://github.com/krtab/agnos";
-    license = licenses.mit;
-    maintainers = with maintainers; [ justinas ];
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ justinas ];
   };
 
   passthru.tests = nixosTests.agnos;
diff --git a/pkgs/by-name/ag/agola/package.nix b/pkgs/by-name/ag/agola/package.nix
index a34500fa7e3f..19548ee28718 100644
--- a/pkgs/by-name/ag/agola/package.nix
+++ b/pkgs/by-name/ag/agola/package.nix
@@ -34,10 +34,10 @@ buildGoModule {
   # somehow the tests get stuck
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "CI/CD Redefined";
     homepage = "https://agola.io";
-    maintainers = with maintainers; [ happysalada ];
-    license = licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
+    license = with lib.licenses; [ mit ];
   };
 }
diff --git a/pkgs/by-name/ah/ahoviewer/package.nix b/pkgs/by-name/ah/ahoviewer/package.nix
index bf811cf6347d..98bea9699a5c 100644
--- a/pkgs/by-name/ah/ahoviewer/package.nix
+++ b/pkgs/by-name/ah/ahoviewer/package.nix
@@ -66,14 +66,14 @@ stdenv.mkDerivation rec {
     --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/ahodesuka/ahoviewer";
     description = "GTK2 image viewer, manga reader, and booru browser";
     mainProgram = "ahoviewer";
-    maintainers = with maintainers; [ xzfc ];
-    license = licenses.mit;
+    maintainers = with lib.maintainers; [ xzfc ];
+    license = with lib.licenses; [ mit ];
     # Unintentionally not working on Darwin:
     # https://github.com/ahodesuka/ahoviewer/issues/62
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ai/aiac/package.nix b/pkgs/by-name/ai/aiac/package.nix
index ffa316e45412..95241ad4556c 100644
--- a/pkgs/by-name/ai/aiac/package.nix
+++ b/pkgs/by-name/ai/aiac/package.nix
@@ -23,11 +23,11 @@ buildGoModule rec {
     "-X github.com/gofireflyio/aiac/v4/libaiac.Version=v${version}"
   ];
 
-  meta = with lib; {
+  meta = {
     description = ''Artificial Intelligence Infrastructure-as-Code Generator'';
     mainProgram = "aiac";
     homepage = "https://github.com/gofireflyio/aiac/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ qjoly ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ qjoly ];
   };
 }
diff --git a/pkgs/by-name/ai/aileron/package.nix b/pkgs/by-name/ai/aileron/package.nix
index f57c084e6eb5..0eeecfebaa4a 100644
--- a/pkgs/by-name/ai/aileron/package.nix
+++ b/pkgs/by-name/ai/aileron/package.nix
@@ -26,14 +26,14 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "http://dotcolon.net/font/aileron/";
     description = "Helvetica font in nine weights";
-    platforms = platforms.all;
-    maintainers = with maintainers; [
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
       leenaars
       minijackson
     ];
-    license = licenses.cc0;
+    license = with lib.licenses; [ cc0 ];
   };
 }
diff --git a/pkgs/by-name/ai/air/package.nix b/pkgs/by-name/ai/air/package.nix
index 803b31f0b809..79ad6f96569c 100644
--- a/pkgs/by-name/ai/air/package.nix
+++ b/pkgs/by-name/ai/air/package.nix
@@ -25,11 +25,11 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  meta = with lib; {
+  meta = {
     description = "Live reload for Go apps";
     mainProgram = "air";
     homepage = "https://github.com/air-verse/air";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ Gonzih ];
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ Gonzih ];
   };
 }
diff --git a/pkgs/by-name/ai/airbuddy/package.nix b/pkgs/by-name/ai/airbuddy/package.nix
index 9c5a2231869f..67a2f6e8cb9a 100644
--- a/pkgs/by-name/ai/airbuddy/package.nix
+++ b/pkgs/by-name/ai/airbuddy/package.nix
@@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchurl {
     name = "AirBuddy.dmg";
     url = "https://download.airbuddy.app/WebDownload/AirBuddy_v${finalAttrs.version}.dmg";
-    hash = "sha256-cwvSFvaREbF+JvV5Y5dFaj6fZbzdzcjBgzdQ9WDcCFY=";
+    hash = "sha256-envrZqcWASJN8j7LTdbOpE9RjOe3yeX8FzFYCxU/QlQ=";
   };
 
   dontPatch = true;
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Take Control of Your Wireless Devices on macOS";
     longDescription = ''
       Open your AirPods case next to your Mac to see the status right away, just like it works on your iPhone or iPad.
@@ -42,9 +42,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     '';
     homepage = "https://v2.airbuddy.app";
     changelog = "https://support.airbuddy.app/articles/airbuddy-2-changelog";
-    license = with licenses; [ unfree ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ stepbrobd ];
+    license = with lib.licenses; [ unfree ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ stepbrobd ];
     platforms = [
       "aarch64-darwin"
       "x86_64-darwin"
diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index 5026eab49fd5..742ccd185f6d 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -126,11 +126,11 @@ rustPlatform.buildRustPackage {
     "airshipper"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Provides automatic updates for the voxel RPG Veloren";
     mainProgram = "airshipper";
     homepage = "https://www.veloren.net";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ yusdacra ];
+    license = with lib.licenses; [ gpl3 ];
+    maintainers = with lib.maintainers; [ yusdacra ];
   };
 }
diff --git a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
index d1d397132ba5..7aefb822e420 100644
--- a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
@@ -15,10 +15,10 @@ let
 in
 runCommand "${alsa-lib.pname}-${alsa-lib.version}"
   {
-    meta = with lib; {
+    meta = {
       description = "Wrapper to ease access to ALSA plugins";
       mainProgram = "aserver";
-      platforms = platforms.linux;
+      platforms = lib.platforms.linux;
     };
     outputs = alsa-lib.outputs;
   }
diff --git a/pkgs/by-name/al/alsa-oss/package.nix b/pkgs/by-name/al/alsa-oss/package.nix
index 494d56feab97..c042d91119b3 100644
--- a/pkgs/by-name/al/alsa-oss/package.nix
+++ b/pkgs/by-name/al/alsa-oss/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "ASOUND_STATE_DIR=$(TMPDIR)/dummy" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.alsa-project.org/";
     description = "ALSA, the Advanced Linux Sound Architecture alsa-oss emulation";
     mainProgram = "aoss";
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
       MIDI functionality to the Linux-based operating system.
     '';
 
-    license = licenses.gpl2;
-    platforms = platforms.linux;
+    license = with lib.licenses; [ gpl2 ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/al/alsa-scarlett-gui/package.nix b/pkgs/by-name/al/alsa-scarlett-gui/package.nix
index ca24560d3ab9..1ef3c1318ab2 100644
--- a/pkgs/by-name/al/alsa-scarlett-gui/package.nix
+++ b/pkgs/by-name/al/alsa-scarlett-gui/package.nix
@@ -55,12 +55,12 @@ stdenv.mkDerivation rec {
   # causes redefinition of _FORTIFY_SOURCE
   hardeningDisable = [ "fortify3" ];
 
-  meta = with lib; {
+  meta = {
     description = "GUI for alsa controls presented by Focusrite Scarlett Gen 2/3/4 Mixer Driver";
     mainProgram = "alsa-scarlett-gui";
     homepage = "https://github.com/geoffreybennett/alsa-scarlett-gui";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ mdorman ];
-    platforms = platforms.linux;
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ mdorman ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/al/alsa-topology-conf/package.nix b/pkgs/by-name/al/alsa-topology-conf/package.nix
index 87cb278760da..b53422468ef1 100644
--- a/pkgs/by-name/al/alsa-topology-conf/package.nix
+++ b/pkgs/by-name/al/alsa-topology-conf/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.alsa-project.org/";
     description = "ALSA topology configuration files";
 
@@ -33,8 +33,8 @@ stdenv.mkDerivation rec {
       MIDI functionality to the Linux-based operating system.
     '';
 
-    license = licenses.bsd3;
-    maintainers = [ maintainers.roastiek ];
-    platforms = platforms.linux ++ platforms.freebsd;
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ roastiek ];
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
   };
 }
diff --git a/pkgs/by-name/al/alsaequal/package.nix b/pkgs/by-name/al/alsaequal/package.nix
index 924e9ca0b47d..5e81cdf16304 100644
--- a/pkgs/by-name/al/alsaequal/package.nix
+++ b/pkgs/by-name/al/alsaequal/package.nix
@@ -40,10 +40,10 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/lib/alsa-lib"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Real-time adjustable equalizer plugin for ALSA";
     homepage = "https://github.com/bassdr/alsaequal";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ymeister ];
+    license = with lib.licenses; [ gpl2Plus ];
+    maintainers = with lib.maintainers; [ ymeister ];
   };
 }
diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
index e36add0cc407..51b74e8e8674 100644
--- a/pkgs/by-name/al/altair/package.nix
+++ b/pkgs/by-name/al/altair/package.nix
@@ -31,12 +31,12 @@ appimageTools.wrapType2 {
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Feature-rich GraphQL Client IDE";
     mainProgram = "altair";
     homepage = "https://github.com/imolorhe/altair";
-    license = licenses.mit;
-    maintainers = with maintainers; [ evalexpr ];
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ evalexpr ];
     platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/by-name/al/altdns/package.nix b/pkgs/by-name/al/altdns/package.nix
index 549576644db7..81cfe86dc356 100644
--- a/pkgs/by-name/al/altdns/package.nix
+++ b/pkgs/by-name/al/altdns/package.nix
@@ -39,11 +39,11 @@ python3.pkgs.buildPythonApplication {
     "altdns"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Generates permutations, alterations and mutations of subdomains and then resolves them";
     homepage = "https://github.com/infosec-au/altdns";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ octodi ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ octodi ];
     mainProgram = "altdns";
   };
 }
diff --git a/pkgs/by-name/al/altermime/package.nix b/pkgs/by-name/al/altermime/package.nix
index 41c5ef19e828..61171987333e 100644
--- a/pkgs/by-name/al/altermime/package.nix
+++ b/pkgs/by-name/al/altermime/package.nix
@@ -26,10 +26,10 @@ gccStdenv.mkDerivation rec {
     substituteInPlace Makefile --replace "/usr/local" "$out"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "MIME alteration tool";
-    maintainers = [ maintainers.raskin ];
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.all;
     license.fullName = "alterMIME LICENSE";
     downloadPage = "https://pldaniels.com/altermime/";
     mainProgram = "altermime";
diff --git a/pkgs/by-name/al/althttpd/package.nix b/pkgs/by-name/al/althttpd/package.nix
index 2dd7f0439dcb..3094ddc0bf75 100644
--- a/pkgs/by-name/al/althttpd/package.nix
+++ b/pkgs/by-name/al/althttpd/package.nix
@@ -23,12 +23,12 @@ stdenv.mkDerivation {
     install -Dm755 -t $out/bin althttpd
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Althttpd webserver";
     homepage = "https://sqlite.org/althttpd/";
-    license = licenses.publicDomain;
-    maintainers = with maintainers; [ siraben ];
-    platforms = platforms.all;
+    license = with lib.licenses; [ publicDomain ];
+    maintainers = with lib.maintainers; [ siraben ];
+    platforms = lib.platforms.all;
     mainProgram = "althttpd";
   };
 }
diff --git a/pkgs/by-name/al/altserver-linux/package.nix b/pkgs/by-name/al/altserver-linux/package.nix
index 30614f51c7a0..782bbc8f6501 100644
--- a/pkgs/by-name/al/altserver-linux/package.nix
+++ b/pkgs/by-name/al/altserver-linux/package.nix
@@ -26,13 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/NyaMisty/AltServer-Linux";
     description = "AltServer for AltStore, but on-device. Requires root privileges as well as running a custom anisette server currently";
-    license = licenses.agpl3Only;
+    license = with lib.licenses; [ agpl3Only ];
     mainProgram = "alt-server";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ max-amb ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ max-amb ];
   };
 })
diff --git a/pkgs/by-name/al/alttab/package.nix b/pkgs/by-name/al/alttab/package.nix
index 15ff4dad4d80..84b4bac33a34 100644
--- a/pkgs/by-name/al/alttab/package.nix
+++ b/pkgs/by-name/al/alttab/package.nix
@@ -62,12 +62,12 @@ stdenv.mkDerivation rec {
     xorg.xprop
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/sagb/alttab";
     description = "X11 window switcher designed for minimalistic window managers or standalone X11 session";
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-    maintainers = [ ];
+    license = with lib.licenses; [ gpl3Plus ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "alttab";
   };
 }
diff --git a/pkgs/by-name/al/alttpr-opentracker/package.nix b/pkgs/by-name/al/alttpr-opentracker/package.nix
index 21fbc80973ec..54f9009f1e32 100644
--- a/pkgs/by-name/al/alttpr-opentracker/package.nix
+++ b/pkgs/by-name/al/alttpr-opentracker/package.nix
@@ -65,17 +65,17 @@ buildDotnetModule rec {
     "libintl.so.8"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Tracking application for A Link to the Past Randomizer";
     homepage = "https://github.com/trippsc2/OpenTracker";
-    sourceProvenance = with sourceTypes; [
+    sourceProvenance = with lib.sourceTypes; [
       fromSource
       # deps
       binaryBytecode
       binaryNativeCode
     ];
-    license = licenses.mit;
-    maintainers = [ ];
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "OpenTracker";
     platforms = [ "x86_64-linux" ];
   };
diff --git a/pkgs/by-name/al/alure/package.nix b/pkgs/by-name/al/alure/package.nix
index 67a36b9b1534..a2c9571f4ff1 100644
--- a/pkgs/by-name/al/alure/package.nix
+++ b/pkgs/by-name/al/alure/package.nix
@@ -18,10 +18,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ openal ];
 
-  meta = with lib; {
+  meta = {
     description = "Utility library to help manage common tasks with OpenAL applications";
     homepage = "https://github.com/kcat/alure";
-    license = licenses.mit;
-    platforms = platforms.linux;
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/al/alure2/package.nix b/pkgs/by-name/al/alure2/package.nix
index e9c5af6d9df4..82cdb131f5a3 100644
--- a/pkgs/by-name/al/alure2/package.nix
+++ b/pkgs/by-name/al/alure2/package.nix
@@ -28,11 +28,11 @@ stdenv.mkDerivation {
     libsndfile
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Utility library for OpenAL, providing a C++ API and managing common tasks that include file loading, caching, and streaming";
     homepage = "https://github.com/kcat/alure";
-    license = licenses.zlib;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ McSinyx ];
+    license = with lib.licenses; [ zlib ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ McSinyx ];
   };
 }
diff --git a/pkgs/by-name/am/am2rlauncher/package.nix b/pkgs/by-name/am/am2rlauncher/package.nix
index 5e3b02984760..db552a79226e 100644
--- a/pkgs/by-name/am/am2rlauncher/package.nix
+++ b/pkgs/by-name/am/am2rlauncher/package.nix
@@ -115,7 +115,7 @@ buildDotnetModule {
     mv $out/bin/AM2RLauncher.Gtk $out/bin/AM2RLauncher
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/AM2R-Community-Developers/AM2RLauncher";
     description = "Front-end for dealing with AM2R updates and mods";
     longDescription = ''
@@ -123,9 +123,9 @@ buildDotnetModule {
       AM2R-Community-Updates, creating APKs for Android use, as well as Mods for
       AM2R.
     '';
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ nsnelson ];
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ nsnelson ];
     mainProgram = "AM2RLauncher";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix b/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
index 16906329437c..ae49c5fd7475 100644
--- a/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
+++ b/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
@@ -32,11 +32,11 @@ buildGoModule rec {
     command = "docker-credential-ecr-login -v";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Amazon ECR Docker Credential Helper is a credential helper for the Docker daemon that makes it easier to use Amazon Elastic Container Registry";
     homepage = "https://github.com/awslabs/amazon-ecr-credential-helper";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ kalbasit ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ kalbasit ];
     mainProgram = "docker-credential-ecr-login";
   };
 }
diff --git a/pkgs/by-name/am/amazon-ecs-cli/package.nix b/pkgs/by-name/am/amazon-ecs-cli/package.nix
index 7242f8cf113a..b10377333ac6 100644
--- a/pkgs/by-name/am/amazon-ecs-cli/package.nix
+++ b/pkgs/by-name/am/amazon-ecs-cli/package.nix
@@ -30,13 +30,13 @@ stdenv.mkDerivation rec {
     chmod +x $out/bin/ecs-cli
   ''; # */
 
-  meta = with lib; {
+  meta = {
     homepage = "https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ECS_CLI.html";
     description = "Amazon ECS command line interface";
     longDescription = "The Amazon Elastic Container Service (Amazon ECS) command line interface (CLI) provides high-level commands to simplify creating, updating, and monitoring clusters and tasks from a local development environment.";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.asl20;
-    maintainers = with maintainers; [ Scriptkiddi ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
