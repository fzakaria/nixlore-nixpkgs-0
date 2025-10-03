From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/5]_sdr-j-fm:_3.16-unstable-2023-12-07_=E2=86=92_3.20?=
Date: Fri, 03 Oct 2025 19:46:48 +0000
Message-ID: <448315.patch.424e2d884c45@nixpkgs.nixlore.dev>
In-Reply-To: <448315@nixpkgs.nixlore.dev>
References: <448315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448315/commits/424e2d884c45ee4e8e718fc49c5cdba2c3a7d551
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdr-j-fm/package.nix | 30 ++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sd/sdr-j-fm/package.nix b/pkgs/by-name/sd/sdr-j-fm/package.nix
index 7e9d44689810..55c5ca80691b 100644
--- a/pkgs/by-name/sd/sdr-j-fm/package.nix
+++ b/pkgs/by-name/sd/sdr-j-fm/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   qt5,
@@ -16,18 +17,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdr-j-fm";
-  # The stable release doen't include the commit the came after 3.16 which
-  # added support for cmake options instead of using cmake set() commands. See
-  # also: https://github.com/JvanKatwijk/sdr-j-fm/pull/25
-  version = "3.16-unstable-2023-12-07";
+  version = "3.20";
 
   src = fetchFromGitHub {
     owner = "JvanKatwijk";
     repo = "sdr-j-fm";
-    rev = "8e3a67f8fbf72dd6968cbeb2e3d7d513fd107c71";
-    hash = "sha256-l9WqfhDp2V01lhleYZqRpmyL1Ww+tJj10bjkMMlvyA0=";
+    tag = finalAttrs.version;
+    hash = "sha256-qNSmBVY1n5+DR9k1d+nY11gBrYS7Ah774R2FMgCR4ks=";
   };
 
+  patches = [
+    # Fix linking error, https://github.com/JvanKatwijk/sdr-j-fm/pull/26
+    (fetchpatch {
+      url = "https://github.com/JvanKatwijk/sdr-j-fm/pull/26/commits/b336b5175a267347e037adb333669e571f7bde01.patch";
+      hash = "sha256-xYNR6XZVSKKk+s/DQJFGaSGc2U+P1AWFIeiRnGfpZX8=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     qt5.wrapQtAppsHook
@@ -53,7 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
       SDRPLAY = true;
       SDRPLAY_V3 = true;
       HACKRF = true;
+      LIME = true;
       PLUTO = true;
+      RTLSDR = true;
       # Some more cmake flags are mentioned in upstream's CMakeLists.txt file
       # but they don't actually make a difference.
     }
@@ -63,15 +71,17 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # Weird default of upstream
     mv $out/linux-bin $out/bin
+    mv $out/bin/fmreceiver{-3.15,}
   '';
 
-  meta = with lib; {
+  meta = {
     description = "SDR based FM radio receiver software";
     homepage = "https://github.com/JvanKatwijk/sdr-j-fm";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ doronbehar ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ doronbehar ];
     # Upstream doesn't find libusb1 on Darwin. Upstream probably doesn't
     # support it officially.
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
+    mainProgram = "fmreceiver";
   };
 })
