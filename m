From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: refactor package definitions finalAttrs, meta section
Date: Sat, 09 Aug 2025 12:36:57 +0000
Message-ID: <432243.patch.ca82fed21519@nixpkgs.nixlore.dev>
In-Reply-To: <432243@nixpkgs.nixlore.dev>
References: <432243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432243/commits/ca82fed2151932ab1765d54ce1868205d54fe7d9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adementary-theme/package.nix  | 16 +++++-----
 pkgs/by-name/ad/adenum/package.nix            | 14 ++++-----
 pkgs/by-name/ad/adguardian/package.nix        |  8 ++---
 pkgs/by-name/ad/adidnsdump/package.nix        | 14 ++++-----
 pkgs/by-name/ad/adif-multitool/package.nix    |  6 ++--
 pkgs/by-name/ad/adl/package.nix               |  8 ++---
 pkgs/by-name/ad/adminerevo/package.nix        |  8 ++---
 pkgs/by-name/ad/adolc/package.nix             |  6 ++--
 pkgs/by-name/ad/adslib/package.nix            |  8 ++---
 .../ad/adwaita-icon-theme-legacy/package.nix  |  8 ++---
 pkgs/by-name/ae/aemu/package.nix              |  8 ++---
 pkgs/by-name/ae/aeolus-stops/package.nix      | 20 ++++++-------
 pkgs/by-name/ae/aeron-cpp/package.nix         | 14 ++++-----
 pkgs/by-name/ae/aeron/package.nix             | 30 +++++++++----------
 pkgs/by-name/ae/aesfix/package.nix            | 12 ++++----
 pkgs/by-name/ae/aeskeyfind/package.nix        | 14 ++++-----
 .../afterglow-cursors-recolored/package.nix   |  8 ++---
 pkgs/by-name/ag/agave/package.nix             |  8 ++---
 pkgs/by-name/ag/agdsn-zsh-config/package.nix  | 16 +++++-----
 pkgs/by-name/ag/age-plugin-1p/package.nix     |  8 ++---
 pkgs/by-name/ag/age-plugin-ledger/package.nix |  6 ++--
 pkgs/by-name/ag/age-plugin-tpm/package.nix    |  8 ++---
 pkgs/by-name/ag/agedu/package.nix             |  8 ++---
 pkgs/by-name/ag/agenda/package.nix            | 18 +++++------
 .../by-name/ag/agkozak-zsh-prompt/package.nix | 16 +++++-----
 pkgs/by-name/ah/ahoviewer/package.nix         | 16 +++++-----
 pkgs/by-name/ai/aileron/package.nix           |  8 ++---
 pkgs/by-name/ai/airbuddy/package.nix          | 10 +++----
 pkgs/by-name/ai/airsonic/package.nix          | 16 +++++-----
 pkgs/by-name/kl/klog-time-tracker/package.nix |  8 ++---
 pkgs/by-name/rl/rlottie/package.nix           | 16 +++++-----
 31 files changed, 181 insertions(+), 183 deletions(-)

diff --git a/pkgs/by-name/ad/adementary-theme/package.nix b/pkgs/by-name/ad/adementary-theme/package.nix
index 9c844a14655f..114493990131 100644
--- a/pkgs/by-name/ad/adementary-theme/package.nix
+++ b/pkgs/by-name/ad/adementary-theme/package.nix
@@ -6,15 +6,15 @@
   sassc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "adementary-theme";
   version = "201905r1";
 
   src = fetchFromGitHub {
     owner = "hrdwrrsk";
     repo = "adementary-theme";
-    rev = version;
-    sha256 = "14y5s18g9r2c1ciw1skfksn09gvqgy8vjvwbr0z8gacf0jc2apqk";
+    tag = finalAttrs.version;
+    hash = "sha256-E18lmASOqYc+yItvuZF/eL8ErJ5u6sAjC0zk9FDQxZM=";
   };
 
   preBuild = ''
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
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/ad/adenum/package.nix b/pkgs/by-name/ad/adenum/package.nix
index 64ecceca93b5..d3ea45dd76d0 100644
--- a/pkgs/by-name/ad/adenum/package.nix
+++ b/pkgs/by-name/ad/adenum/package.nix
@@ -2,10 +2,10 @@
   lib,
   fetchFromGitHub,
   john,
-  python3,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication {
+python3Packages.buildPythonApplication {
   pname = "adenum";
   version = "0-unstable-2022-04-01";
   format = "other";
@@ -17,8 +17,8 @@ python3.pkgs.buildPythonApplication {
     hash = "sha256-8s4Kmt4ZjYbQGGVDWKfuRZ6kthcL8FiQytoq9Koy7Kc=";
   };
 
-  propagatedBuildInputs =
-    with python3.pkgs;
+  dependencies =
+    with python3Packages;
     [
       impacket
       pwntools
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
index 1e3331099c55..bcc15b3a28d4 100644
--- a/pkgs/by-name/ad/adguardian/package.nix
+++ b/pkgs/by-name/ad/adguardian/package.nix
@@ -11,17 +11,17 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "Lissy93";
     repo = "AdGuardian-Term";
-    rev = version;
+    tag = version;
     hash = "sha256-WxrSmCwLnXXs5g/hN3xWE66P5n0RD/L9MJpf5N2iNtY=";
   };
 
   cargoHash = "sha256-yPDysaslL/7N60eZ/hqZl5ZXIsof/pvlgHYfW1mIWtI=";
 
-  meta = with lib; {
+  meta = {
     description = "Terminal-based, real-time traffic monitoring and statistics for your AdGuard Home instance";
     mainProgram = "adguardian";
     homepage = "https://github.com/Lissy93/AdGuardian-Term";
-    license = licenses.mit;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
diff --git a/pkgs/by-name/ad/adidnsdump/package.nix b/pkgs/by-name/ad/adidnsdump/package.nix
index b935efd8552d..bc0c35880a72 100644
--- a/pkgs/by-name/ad/adidnsdump/package.nix
+++ b/pkgs/by-name/ad/adidnsdump/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "adidnsdump";
   version = "1.4.0";
   pyproject = true;
@@ -16,21 +16,21 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-gKOIZuXYm8ltaajmOZXulPX5dI4fWz4xiZ8W0kPpcRk=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     impacket
     ldap3
   ];
 
   pythonImportsCheck = [ "adidnsdump" ];
 
-  meta = with lib; {
+  meta = {
     description = "Active Directory Integrated DNS dumping by any authenticated user";
     homepage = "https://github.com/dirkjanm/adidnsdump";
     changelog = "https://github.com/dirkjanm/adidnsdump/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "adidnsdump";
   };
 }
diff --git a/pkgs/by-name/ad/adif-multitool/package.nix b/pkgs/by-name/ad/adif-multitool/package.nix
index b2e8b0d65924..58ee6fa78ec9 100644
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
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mafo ];
     mainProgram = "adifmt";
   };
 }
diff --git a/pkgs/by-name/ad/adl/package.nix b/pkgs/by-name/ad/adl/package.nix
index 220f092313a4..1f4559144f4f 100644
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
+    license = lib.licenses.gpl3Only;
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
index aa039a0c99da..edd02e84f195 100644
--- a/pkgs/by-name/ad/adslib/package.nix
+++ b/pkgs/by-name/ad/adslib/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
     owner = "stlehmann";
     repo = "ADS";
     rev = "c457b60d61d73325837ca50be2cc997c4792d481";
-    sha256 = "11r86xa8fr4z957hd0abn8x7182nz30a198d02y7gzpbhpi3z43k";
+    hash = "sha256-c5A/4oXr/ne8AA2loMD4VqBwOrJLgQZPSZ9kh1Q3KIc=";
   };
 
   installPhase = ''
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
index e798acf99c7b..fd366883870a 100644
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
+    license = lib.licenses.cc-by-sa-30;
+    teams = with lib.teams; [ gnome ];
+    platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ae/aemu/package.nix b/pkgs/by-name/ae/aemu/package.nix
index 910e5acae139..06e4cb39de46 100644
--- a/pkgs/by-name/ae/aemu/package.nix
+++ b/pkgs/by-name/ae/aemu/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitiles {
     url = "https://android.googlesource.com/platform/hardware/google/aemu";
-    rev = "v${finalAttrs.version}-aemu-release";
+    tag = "v${finalAttrs.version}-aemu-release";
     hash = "sha256-8UMm2dXdvmX6rUn4wQWuqI8bamwgf0x/5BQT+7atzjY=";
   };
 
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
index ad53cee02e76..8bd341a6fabc 100644
--- a/pkgs/by-name/ae/aeolus-stops/package.nix
+++ b/pkgs/by-name/ae/aeolus-stops/package.nix
@@ -4,37 +4,35 @@
   fetchurl,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stops";
   version = "0.4.0";
 
   src = fetchurl {
-    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/stops-${finalAttrs.version}.tar.bz2";
     hash = "sha256-DnmguOAGyw9nv88ekJfbC04Qwbsw5tXEAaKeiCQR/LA=";
   };
 
   outputHashMode = "recursive";
   outputHash = "sha256-gGHowq7g7MZmnhrpqG+3wNLwQCtpiBB88euIKeQIpJ0=";
 
-  subdir = "share/Aeolus/stops";
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/${subdir}
-    cp -r * $out/${subdir}
+    mkdir -p $out/share/Aeolus/stops
+    cp -r * $out/share/Aeolus/stops
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Aeolus synthesizer instrument definitions";
     homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/aeolus/index.html";
-    license = licenses.lgpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       nico202
       orivej
     ];
   };
-}
+})
diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
index 4504ed3d2781..9128d06f128f 100644
--- a/pkgs/by-name/ae/aeron-cpp/package.nix
+++ b/pkgs/by-name/ae/aeron-cpp/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "real-logic";
     repo = "aeron";
-    rev = version;
+    tag = version;
     hash = "sha256-sROEZVOfScrlqMLbfrPtw3LQCQ5TfMcrLiP6j/Z9rSM=";
   };
 
@@ -113,15 +113,15 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Aeron Messaging C++ Library";
     homepage = "https://aeron.io/";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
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
index e24a4db1c012..dec0b97418d5 100644
--- a/pkgs/by-name/ae/aeron/package.nix
+++ b/pkgs/by-name/ae/aeron/package.nix
@@ -92,8 +92,8 @@ stdenv.mkDerivation {
     runHook preInstall
 
     mkdir --parents "$out/share/java"
-    ln --symbolic "${aeronAll.jar}" "$out/share/java/${pname}-all.jar"
-    ln --symbolic "${aeronSamples.jar}" "$out/share/java/${pname}-samples.jar"
+    ln --symbolic "${aeronAll.jar}" "$out/share/java/aeron-all.jar"
+    ln --symbolic "${aeronSamples.jar}" "$out/share/java/aeron-samples.jar"
 
     runHook postInstall
   '';
@@ -106,27 +106,27 @@ stdenv.mkDerivation {
         --add-flags "$2"
     }
 
-    wrap "${pname}-media-driver" io.aeron.driver.MediaDriver
-    wrap "${pname}-stat" io.aeron.samples.AeronStat
-    wrap "${pname}-archiving-media-driver" io.aeron.archive.ArchivingMediaDriver
-    wrap "${pname}-archive-tool" io.aeron.archive.ArchiveTool
-    wrap "${pname}-logging-agent" io.aeron.agent.DynamicLoggingAgent
-    wrap "${pname}-clustered-media-driver" io.aeron.cluster.ClusteredMediaDriver
-    wrap "${pname}-cluster-tool" io.aeron.cluster.ClusterTool
+    wrap "aeron-media-driver" io.aeron.driver.MediaDriver
+    wrap "aeron-stat" io.aeron.samples.AeronStat
+    wrap "aeron-archiving-media-driver" io.aeron.archive.ArchivingMediaDriver
+    wrap "aeron-archive-tool" io.aeron.archive.ArchiveTool
+    wrap "aeron-logging-agent" io.aeron.agent.DynamicLoggingAgent
+    wrap "aeron-clustered-media-driver" io.aeron.cluster.ClusteredMediaDriver
+    wrap "aeron-cluster-tool" io.aeron.cluster.ClusterTool
   '';
 
   passthru = {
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
+    license = lib.licenses.asl20;
+    mainProgram = "aeron-media-driver";
+    maintainers = with lib.maintainers; [ vaci ];
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
     ];
   };
 }
diff --git a/pkgs/by-name/ae/aesfix/package.nix b/pkgs/by-name/ae/aesfix/package.nix
index 4a48a5c553e5..efcd8b8b794d 100644
--- a/pkgs/by-name/ae/aesfix/package.nix
+++ b/pkgs/by-name/ae/aesfix/package.nix
@@ -4,13 +4,13 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "aesfix";
   version = "1.0.1";
 
   src = fetchurl {
-    url = "https://citpsite.s3.amazonaws.com/memory-content/src/aesfix-${version}.tar.gz";
-    sha256 = "sha256-exd+h2yu5qrkjwEjEC8R32WUpzhIP5pH8sdv6BzARdQ=";
+    url = "https://citpsite.s3.amazonaws.com/memory-content/src/aesfix-${finalAttrs.version}.tar.gz";
+    hash = "sha256-exd+h2yu5qrkjwEjEC8R32WUpzhIP5pH8sdv6BzARdQ=";
   };
   installPhase = ''
     runHook preInstall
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
-}
+})
diff --git a/pkgs/by-name/ae/aeskeyfind/package.nix b/pkgs/by-name/ae/aeskeyfind/package.nix
index 5a472b82e7b6..555c5174d9fb 100644
--- a/pkgs/by-name/ae/aeskeyfind/package.nix
+++ b/pkgs/by-name/ae/aeskeyfind/package.nix
@@ -4,13 +4,13 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "aeskeyfind";
   version = "1.0";
 
   src = fetchurl {
-    url = "https://citpsite.s3.amazonaws.com/memory-content/src/aeskeyfind-${version}.tar.gz";
-    sha256 = "sha256-FBflwbYehruVJ9sfW+4ZlaDuqCR12zy8iA4Ev3Bgg+Q=";
+    url = "https://citpsite.s3.amazonaws.com/memory-content/src/aeskeyfind-${finalAttrs.version}.tar.gz";
+    hash = "sha256-FBflwbYehruVJ9sfW+4ZlaDuqCR12zy8iA4Ev3Bgg+Q=";
   };
 
   installPhase = ''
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
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fedx-sudo ];
   };
 
-}
+})
diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
index 94f8460645fe..733c3df8c963 100644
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
+      license = lib.licenses.gpl3Plus;
     };
   }
diff --git a/pkgs/by-name/ag/agave/package.nix b/pkgs/by-name/ag/agave/package.nix
index e0fb5f0e508b..fd9b0ecf854f 100644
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
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/ag/agdsn-zsh-config/package.nix b/pkgs/by-name/ag/agdsn-zsh-config/package.nix
index f7ee3274653b..b7cf183ffa65 100644
--- a/pkgs/by-name/ag/agdsn-zsh-config/package.nix
+++ b/pkgs/by-name/ag/agdsn-zsh-config/package.nix
@@ -4,15 +4,15 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "agdsn-zsh-config";
   version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "agdsn";
     repo = "agdsn-zsh-config";
-    tag = "v${version}";
-    sha256 = "sha256-8POQPk/hsJBMJ/ZJe9XzVj7Rd7C2+QnpzgYbUR0s3Fc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8POQPk/hsJBMJ/ZJe9XzVj7Rd7C2+QnpzgYbUR0s3Fc=";
   };
 
   dontBuild = true;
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
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ fugi ];
   };
-}
+})
diff --git a/pkgs/by-name/ag/age-plugin-1p/package.nix b/pkgs/by-name/ag/age-plugin-1p/package.nix
index 453c3752cbdf..5f9519fafadd 100644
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
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ Enzime ];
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
index 73437e75bd37..244fdc44913a 100644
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
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
       kranzes
       sgo
     ];
diff --git a/pkgs/by-name/ag/agedu/package.nix b/pkgs/by-name/ag/agedu/package.nix
index 24509c5e0030..c839333b2186 100644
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
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ symphorien ];
+    platforms = lib.platforms.unix;
     mainProgram = "agedu";
   };
 }
diff --git a/pkgs/by-name/ag/agenda/package.nix b/pkgs/by-name/ag/agenda/package.nix
index b3553b8eb1b5..bf69aaa0a3c4 100644
--- a/pkgs/by-name/ag/agenda/package.nix
+++ b/pkgs/by-name/ag/agenda/package.nix
@@ -16,15 +16,15 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "agenda";
   version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "dahenson";
     repo = "agenda";
-    rev = version;
-    sha256 = "sha256-tzGcqCxIkoBNskpadEqv289Sj5bij9u+LdYySiGdop8=";
+    tag = finalAttrs.version;
+    hash = "sha256-tzGcqCxIkoBNskpadEqv289Sj5bij9u+LdYySiGdop8=";
   };
 
   nativeBuildInputs = [
@@ -56,13 +56,13 @@ stdenv.mkDerivation rec {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Simple, fast, no-nonsense to-do (task) list designed for elementary OS";
     homepage = "https://github.com/dahenson/agenda";
-    maintainers = with maintainers; [ xiorcale ];
-    teams = [ teams.pantheon ];
-    platforms = platforms.linux;
-    license = licenses.gpl3;
+    maintainers = with lib.maintainers; [ xiorcale ];
+    teams = with lib.teams; [ pantheon ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3;
     mainProgram = "com.github.dahenson.agenda";
   };
-}
+})
diff --git a/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix b/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix
index e9ff9c886a75..423eed84ad4a 100644
--- a/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix
+++ b/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix
@@ -4,15 +4,15 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "agkozak-zsh-prompt";
   version = "3.11.4";
 
   src = fetchFromGitHub {
     owner = "agkozak";
     repo = "agkozak-zsh-prompt";
-    tag = "v${version}";
-    sha256 = "sha256-FC9LIZaS6fV20qq6cJC/xQvfsM3DHXatVleH7yBgoNg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FC9LIZaS6fV20qq6cJC/xQvfsM3DHXatVleH7yBgoNg=";
   };
 
   strictDeps = true;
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
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ambroisie ];
   };
-}
+})
diff --git a/pkgs/by-name/ah/ahoviewer/package.nix b/pkgs/by-name/ah/ahoviewer/package.nix
index bf811cf6347d..0b6d94ccfef4 100644
--- a/pkgs/by-name/ah/ahoviewer/package.nix
+++ b/pkgs/by-name/ah/ahoviewer/package.nix
@@ -21,15 +21,15 @@
 
 assert useUnrar -> unrar != null;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ahoviewer";
   version = "1.6.5";
 
   src = fetchFromGitHub {
     owner = "ahodesuka";
     repo = "ahoviewer";
-    rev = version;
-    sha256 = "1avdl4qcpznvf3s2id5qi1vnzy4wgh6vxpnrz777a1s4iydxpcd8";
+    tag = finalAttrs.version;
+    hash = "sha256-qLHbm49EB3XO+dnevg18nPhvd4i4tCj0cNv+yzChbas=";
   };
 
   enableParallelBuilding = true;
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
+    license = lib.licenses.mit;
     # Unintentionally not working on Darwin:
     # https://github.com/ahodesuka/ahoviewer/issues/62
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/ai/aileron/package.nix b/pkgs/by-name/ai/aileron/package.nix
index f57c084e6eb5..67e0346f621a 100644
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
+    license = lib.licenses.cc0;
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
diff --git a/pkgs/by-name/ai/airsonic/package.nix b/pkgs/by-name/ai/airsonic/package.nix
index 2bf56ce8f653..7aba07dca92a 100644
--- a/pkgs/by-name/ai/airsonic/package.nix
+++ b/pkgs/by-name/ai/airsonic/package.nix
@@ -5,13 +5,13 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "airsonic";
   version = "10.6.2";
 
   src = fetchurl {
-    url = "https://github.com/airsonic/airsonic/releases/download/v${version}/airsonic.war";
-    sha256 = "0q3qnqymj3gaa6n79pvbyidn1ga99lpngp5wvhlw1aarg1m7vccl";
+    url = "https://github.com/airsonic/airsonic/releases/download/v${finalAttrs.version}/airsonic.war";
+    hash = "sha256-lLF9anhZqcAp3LzcZy9NSb1gW/Rr33SsUeoNWT22eGA=";
   };
 
   buildCommand = ''
@@ -23,12 +23,12 @@ stdenv.mkDerivation rec {
     airsonic-starts = nixosTests.airsonic;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Personal media streamer";
     homepage = "https://airsonic.github.io";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ disassembler ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ disassembler ];
   };
-}
+})
diff --git a/pkgs/by-name/kl/klog-time-tracker/package.nix b/pkgs/by-name/kl/klog-time-tracker/package.nix
index ce68514dd018..92d5082e1b9a 100644
--- a/pkgs/by-name/kl/klog-time-tracker/package.nix
+++ b/pkgs/by-name/kl/klog-time-tracker/package.nix
@@ -11,17 +11,17 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "jotaen";
     repo = "klog";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-Tq780+Gsu2Ym9+DeMpaOhsP2XluyKBh01USnmwlYsTs=";
   };
 
   vendorHash = "sha256-ilV/+Xogy4+5c/Rs0cCSvVTgDhL4mm9V/pxJB3XGDkw=";
 
-  meta = with lib; {
+  meta = {
     description = "Command line tool for time tracking in a human-readable, plain-text file format";
     homepage = "https://klog.jotaen.net";
-    license = licenses.mit;
-    maintainers = [ maintainers.blinry ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ blinry ];
     mainProgram = "klog";
   };
 }
diff --git a/pkgs/by-name/rl/rlottie/package.nix b/pkgs/by-name/rl/rlottie/package.nix
index 6b4c19bbbddd..b1b6c76d05c4 100644
--- a/pkgs/by-name/rl/rlottie/package.nix
+++ b/pkgs/by-name/rl/rlottie/package.nix
@@ -8,15 +8,15 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rlottie";
   version = "0.2";
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "rlottie";
-    rev = "v${version}";
-    sha256 = "10bxr1zf9wxl55d4cw2j02r6sgqln7mbxplhhfvhw0z92fi40kr3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I09AohPpAw63g5DevuqxFD9tsgBScEZaKbTz5H7IfYE=";
   };
 
   patches = [
@@ -41,16 +41,16 @@ stdenv.mkDerivation rec {
     stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
   ) "-U__ARM_NEON__";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/Samsung/rlottie";
     description = "Platform independent standalone c++ library for rendering vector based animations and art in realtime";
-    license = with licenses; [
+    license = with lib.licenses; [
       mit
       bsd3
       mpl11
       ftl
     ];
-    platforms = platforms.all;
-    maintainers = with maintainers; [ CRTified ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ CRTified ];
   };
-}
+})
