From: "avery" <tcm4095@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: replace patchelfUnstable with patchelf
Date: Mon, 02 Nov 2026 10:29:15 +0000
Message-ID: <582182.patch.951ead2d1c97@nixpkgs.nixlore.dev>
In-Reply-To: <582182@nixpkgs.nixlore.dev>
References: <582182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582182/commits/951ead2d1c9703c1f99b6e9b31a04f761c86c46b
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/firefox-bin/default.nix | 2 --
 .../networking/mailreaders/thunderbird-bin/default.nix       | 2 --
 .../networking/mailreaders/thunderbird-bin/linux.nix         | 2 --
 pkgs/by-name/cf/cf/package.nix                               | 4 ----
 pkgs/by-name/de/dell-command-configure/package.nix           | 3 +--
 pkgs/by-name/eu/euro-office-desktopeditors/package.nix       | 2 --
 pkgs/by-name/fl/floorp-bin-unwrapped/package.nix             | 2 --
 pkgs/by-name/ga/gamescope/package.nix                        | 2 +-
 pkgs/by-name/ge/genymotion/package.nix                       | 3 ---
 pkgs/by-name/go/goverlay/package.nix                         | 2 --
 pkgs/by-name/ho/hotspot/package.nix                          | 3 ---
 pkgs/by-name/hp/hp-unified-linux-driver/package.nix          | 3 +--
 pkgs/by-name/hy/hyper-cmd-utils/package.nix                  | 5 -----
 pkgs/by-name/hy/hypershell/package.nix                       | 5 -----
 pkgs/by-name/hy/hyperssh/package.nix                         | 5 -----
 .../by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix | 2 --
 pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix        | 2 --
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix          | 2 --
 pkgs/by-name/mu/mullvad-browser/package.nix                  | 2 --
 pkgs/by-name/pc/pcloud/package.nix                           | 2 --
 pkgs/by-name/to/tor-browser/package.nix                      | 2 --
 pkgs/by-name/zo/zotero/firefox-esr-140-bin.nix               | 2 --
 pkgs/development/python-modules/hebi-py/default.nix          | 2 --
 pkgs/development/web/playwright/chromium-headless-shell.nix  | 2 --
 pkgs/development/web/playwright/webkit.nix                   | 2 --
 25 files changed, 3 insertions(+), 62 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index fc7460f00139..bda5de1d0591 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -24,7 +24,6 @@
   gnupg,
   runtimeShell,
   systemLocale ? config.i18n.defaultLocale or "en_US",
-  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
   applicationName ? "Firefox",
   undmg,
 }:
@@ -78,7 +77,6 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     autoPatchelfHook
-    patchelfUnstable
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     undmg
diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index 14ae59852379..6cfaa0547f56 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -26,7 +26,6 @@
   # linux dependencies
   writeText,
   autoPatchelfHook,
-  patchelfUnstable,
   alsa-lib,
   # darwin dependencies
   undmg,
@@ -135,7 +134,6 @@ else
       config
       writeText
       autoPatchelfHook
-      patchelfUnstable
       alsa-lib
       ;
   }
diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/linux.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/linux.nix
index d94874055d43..9adefc3ecc39 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/linux.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/linux.nix
@@ -9,7 +9,6 @@
   config,
   writeText,
   autoPatchelfHook,
-  patchelfUnstable,
   alsa-lib,
 }:
 
@@ -30,7 +29,6 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = nativeBuildInputs ++ [
     autoPatchelfHook
-    patchelfUnstable
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
index 0c802e435a10..1eccc63b210d 100644
--- a/pkgs/by-name/cf/cf/package.nix
+++ b/pkgs/by-name/cf/cf/package.nix
@@ -10,7 +10,6 @@
   makeBinaryWrapper,
   installShellFiles,
   autoPatchelfHook,
-  patchelfUnstable,
   cacert,
   nix-update-script,
   versionCheckHook,
@@ -56,9 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
-    # Older patchelf corrupts libvips's .init section when extending its RPATH.
-    # https://github.com/NixOS/patchelf/issues/639
-    patchelfUnstable
   ];
 
   # The npm distribution includes native workerd and sharp binaries.
diff --git a/pkgs/by-name/de/dell-command-configure/package.nix b/pkgs/by-name/de/dell-command-configure/package.nix
index 207eb1cf891a..6f856a9f119d 100644
--- a/pkgs/by-name/de/dell-command-configure/package.nix
+++ b/pkgs/by-name/de/dell-command-configure/package.nix
@@ -4,7 +4,6 @@
   fetchurl,
   dpkg,
   autoPatchelfHook,
-  patchelfUnstable,
   openssl,
 }:
 
@@ -102,7 +101,7 @@ stdenv.mkDerivation {
   postFixup = ''
     echo fopen fopen_wrapper > fopen_name_map
     echo access access_wrapper > access_name_map
-    ${patchelfUnstable}/bin/patchelf \
+    patchelf \
       --rename-dynamic-symbols fopen_name_map \
       --rename-dynamic-symbols access_name_map \
       --add-needed ${wrapperLibName} \
diff --git a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
index 5ea0c3e559dc..46110e4ddef3 100644
--- a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
+++ b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchurl,
   buildFHSEnv,
-  patchelfUnstable,
   # Alphabetic ordering below
   alsa-lib,
   at-spi2-atk,
@@ -99,7 +98,6 @@ let
       autoPatchelfHook
       dpkg
       makeWrapper
-      patchelfUnstable
       wrapGAppsHook3
     ];
 
diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
index bc45d19ea164..5873b6c77917 100644
--- a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
+++ b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
@@ -13,7 +13,6 @@
   pciutils,
   pipewire,
   adwaita-icon-theme,
-  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
   undmg,
   writeText,
 }:
@@ -44,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     autoPatchelfHook
-    patchelfUnstable
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     undmg
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 537a5070abc2..5e788d68bebb 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -188,7 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = lib.optionalString enableExecutable ''
     # using patchelf unstable because the stable version corrupts the binary
-    ${lib.getExe buildPackages.patchelfUnstable} $out/bin/gamescope \
+    patchelf $out/bin/gamescope \
       --add-rpath ${vulkan-loader}/lib --add-needed libvulkan.so.1
 
     # --debug-layers flag expects these in the path
diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
index 55a128b9f1dd..34815a2971a0 100644
--- a/pkgs/by-name/ge/genymotion/package.nix
+++ b/pkgs/by-name/ge/genymotion/package.nix
@@ -3,8 +3,6 @@
   lib,
   fetchurl,
   makeWrapper,
-  # instead of default patchelf, for bundled qemu binaries have non-contiguous PT_NOTE segments
-  patchelfUnstable,
   which,
   zlib,
   libGL,
@@ -73,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     which
     xdg-utils
-    patchelfUnstable
   ];
 
   unpackPhase = ''
diff --git a/pkgs/by-name/go/goverlay/package.nix b/pkgs/by-name/go/goverlay/package.nix
index f46c2eaa9260..82c5b21c9ba2 100644
--- a/pkgs/by-name/go/goverlay/package.nix
+++ b/pkgs/by-name/go/goverlay/package.nix
@@ -18,7 +18,6 @@
   mangohud,
   nix-update-script,
   p7zip,
-  patchelfUnstable,
   pciutils,
   polkit,
   procps,
@@ -54,7 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     fpc
     lazarus-qt6
-    patchelfUnstable
     qt6Packages.wrapQtAppsHook
     writableTmpDirAsHomeHook
   ];
diff --git a/pkgs/by-name/ho/hotspot/package.nix b/pkgs/by-name/ho/hotspot/package.nix
index a03208a3e9f8..a51fb2cfe568 100644
--- a/pkgs/by-name/ho/hotspot/package.nix
+++ b/pkgs/by-name/ho/hotspot/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   binutils,
   cmake,
-  patchelfUnstable,
   elfutils,
   fetchFromGitHub,
   fetchpatch,
@@ -31,8 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     kdePackages.extra-cmake-modules
-    # stable patchelf corrupts the binary
-    patchelfUnstable
     qt6.wrapQtAppsHook
   ];
 
diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
index be09e097882b..a8716687f2da 100644
--- a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
+++ b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
@@ -6,7 +6,6 @@
   libxml2_13, # The uld library uses libxml2.so.2 which is provided only in the older version
   fetchurl,
   patchPpdFilesHook,
-  buildPackages,
   replaceVars,
 }:
 
@@ -122,7 +121,7 @@ stdenv.mkDerivation {
 
     echo fopen fopen_wrapper >> name_map
     echo opendir opendir_wrapper >> name_map
-    ${buildPackages.patchelfUnstable}/bin/patchelf \
+    patchelf \
       --rename-dynamic-symbols name_map \
       --add-needed ${wrapperLibName} \
       --set-rpath ${libPath} \
diff --git a/pkgs/by-name/hy/hyper-cmd-utils/package.nix b/pkgs/by-name/hy/hyper-cmd-utils/package.nix
index d6df4ccfb14f..98e06131e045 100644
--- a/pkgs/by-name/hy/hyper-cmd-utils/package.nix
+++ b/pkgs/by-name/hy/hyper-cmd-utils/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchurl,
   fetchFromGitHub,
-  patchelfUnstable,
 }:
 
 buildNpmPackage {
@@ -31,10 +30,6 @@ buildNpmPackage {
     })
   ];
 
-  nativeBuildInputs = [
-    patchelfUnstable # --clear-execstack is only available on 0.18
-  ];
-
   postInstall = ''
     # glibc 2.41+ refuses to make the stack executable if it isn't executable,
     # but a library loaded via `dlopen()` mandates it.
diff --git a/pkgs/by-name/hy/hypershell/package.nix b/pkgs/by-name/hy/hypershell/package.nix
index fad289f15744..daefd0d0b781 100644
--- a/pkgs/by-name/hy/hypershell/package.nix
+++ b/pkgs/by-name/hy/hypershell/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchurl,
   fetchFromGitHub,
-  patchelfUnstable,
 }:
 
 buildNpmPackage rec {
@@ -29,10 +28,6 @@ buildNpmPackage rec {
     })
   ];
 
-  nativeBuildInputs = [
-    patchelfUnstable # --clear-execstack is only available on 0.18
-  ];
-
   doInstallCheck = true;
 
   postInstall = ''
diff --git a/pkgs/by-name/hy/hyperssh/package.nix b/pkgs/by-name/hy/hyperssh/package.nix
index 4e86f9f24d80..a1cca3fb910b 100644
--- a/pkgs/by-name/hy/hyperssh/package.nix
+++ b/pkgs/by-name/hy/hyperssh/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   fetchurl,
   lib,
-  patchelfUnstable,
 }:
 
 buildNpmPackage {
@@ -31,10 +30,6 @@ buildNpmPackage {
     })
   ];
 
-  nativeBuildInputs = [
-    patchelfUnstable # --clear-execstack is only available on 0.18
-  ];
-
   postInstall = ''
     # glibc 2.41+ refuses to make the stack executable if it isn't executable,
     # but a library loaded via `dlopen()` mandates it.
diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
index 4d47843ea426..1584298620bd 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
@@ -4,7 +4,6 @@
   lib,
   libfprint-tod,
   openssl,
-  patchelfUnstable,
   stdenv,
 }:
 
@@ -57,7 +56,6 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     autoPatchelfHook
-    patchelfUnstable # have to use patchelfUnstable to support --rename-dynamic-symbols
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
index 483abdd31b61..7a6e5830084e 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
@@ -4,7 +4,6 @@
   lib,
   libfprint-tod,
   openssl,
-  patchelfUnstable,
   stdenv,
 }:
 
@@ -60,7 +59,6 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     autoPatchelfHook
-    patchelfUnstable # have to use patchelfUnstable to support --rename-dynamic-symbols
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index b948b1a9ba11..efa6137d922f 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -15,7 +15,6 @@
   pipewire,
   adwaita-icon-theme,
   writeText,
-  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
 }:
 
 let
@@ -55,7 +54,6 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     wrapGAppsHook3
     autoPatchelfHook
-    patchelfUnstable
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 728a9025a5e4..d3dd6cad09c8 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -8,7 +8,6 @@
   writeText,
   wrapGAppsHook3,
   autoPatchelfHook,
-  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
   callPackage,
 
   atk,
@@ -146,7 +145,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoPatchelfHook
-    patchelfUnstable
     copyDesktopItems
     makeWrapper
     wrapGAppsHook3
diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index 72ef6f2a22f5..13f47641d0f7 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -18,7 +18,6 @@
   # Build dependencies
   appimageTools,
   autoPatchelfHook,
-  patchelfUnstable,
   fetchzip,
   lib,
   stdenv,
@@ -65,7 +64,6 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     autoPatchelfHook
-    patchelfUnstable
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 9d1291011230..3969b2befcc0 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -7,7 +7,6 @@
   makeWrapper,
   writeText,
   autoPatchelfHook,
-  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
   wrapGAppsHook3,
   callPackage,
 
@@ -147,7 +146,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoPatchelfHook
-    patchelfUnstable
     copyDesktopItems
     makeWrapper
     wrapGAppsHook3
diff --git a/pkgs/by-name/zo/zotero/firefox-esr-140-bin.nix b/pkgs/by-name/zo/zotero/firefox-esr-140-bin.nix
index 161ce79a6039..86cbe03ac91d 100644
--- a/pkgs/by-name/zo/zotero/firefox-esr-140-bin.nix
+++ b/pkgs/by-name/zo/zotero/firefox-esr-140-bin.nix
@@ -15,7 +15,6 @@
   pciutils,
   pipewire,
   adwaita-icon-theme,
-  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
   applicationName ? "Firefox ESR",
   undmg,
 }:
@@ -65,7 +64,6 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     autoPatchelfHook
-    patchelfUnstable
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     undmg
diff --git a/pkgs/development/python-modules/hebi-py/default.nix b/pkgs/development/python-modules/hebi-py/default.nix
index 93f90a100c12..a7e89c02d438 100644
--- a/pkgs/development/python-modules/hebi-py/default.nix
+++ b/pkgs/development/python-modules/hebi-py/default.nix
@@ -5,7 +5,6 @@
   fetchPypi,
   setuptools,
   numpy,
-  patchelfUnstable,
   pyyaml,
   nix-update-script,
 }:
@@ -24,7 +23,6 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
   build-system = [
     setuptools
-    patchelfUnstable # Depends on --clear-execstack which is not in any tagged release yet
   ];
   dependencies = [
     numpy
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index 5e7eccabaa53..67613ab1dbe5 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -6,7 +6,6 @@
   throwSystem,
   stdenv,
   autoPatchelfHook,
-  patchelfUnstable,
 
   alsa-lib,
   at-spi2-atk,
@@ -44,7 +43,6 @@ let
 
     nativeBuildInputs = [
       autoPatchelfHook
-      patchelfUnstable
     ];
 
     buildInputs = [
diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
index 5d252b40be05..91d65c10c749 100644
--- a/pkgs/development/web/playwright/webkit.nix
+++ b/pkgs/development/web/playwright/webkit.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   makeWrapper,
   autoPatchelfHook,
-  patchelfUnstable,
   fetchpatch,
   libjxl,
   brotli,
@@ -138,7 +137,6 @@ let
 
     nativeBuildInputs = [
       autoPatchelfHook
-      patchelfUnstable
       makeWrapper
     ];
     buildInputs = [
