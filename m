From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] treewide: use lib.getExe for dos2unix
Date: Thu, 10 Dec 2026 17:37:08 +0000
Message-ID: <600436.patch.8868bba9bd05@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/8868bba9bd059bcedecf00e0aa00e87a5112211c
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/steam-launcher/default.nix | 2 +-
 pkgs/by-name/ep/epson-escpr/package.nix                        | 2 +-
 pkgs/by-name/le/lerc/package.nix                               | 2 +-
 pkgs/by-name/zx/zxtune/package.nix                             | 2 +-
 pkgs/development/python-modules/mip/default.nix                | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/steam-launcher/default.nix b/pkgs/applications/video/kodi/addons/steam-launcher/default.nix
index dfdc81c627e5..f11decc0bae6 100644
--- a/pkgs/applications/video/kodi/addons/steam-launcher/default.nix
+++ b/pkgs/applications/video/kodi/addons/steam-launcher/default.nix
@@ -31,7 +31,7 @@ buildKodiAddon {
       --replace "\"which\"" "\"${which}/bin/which\"" \
       --replace "\"xdotool\"" "\"${xdotool}/bin/xdotool\"" \
       --replace "\"wmctrl\"" "\"${wmctrl}/bin/wmctrl\""
-    ${dos2unix}/bin/dos2unix $out/share/kodi/addons/script.steam.launcher/resources/scripts/steam-launcher.sh
+    ${lib.getExe dos2unix} $out/share/kodi/addons/script.steam.launcher/resources/scripts/steam-launcher.sh
   '';
 
   meta = {
diff --git a/pkgs/by-name/ep/epson-escpr/package.nix b/pkgs/by-name/ep/epson-escpr/package.nix
index a4b0696ee40a..904755525c1e 100644
--- a/pkgs/by-name/ep/epson-escpr/package.nix
+++ b/pkgs/by-name/ep/epson-escpr/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
   # the patches above are expecting unix line endings, but one of the files
   # being patched has dos line endings in the source tarball
   prePatch = ''
-    ${dos2unix}/bin/dos2unix lib/epson-escpr-api.h
+    ${lib.getExe dos2unix} lib/epson-escpr-api.h
   '';
 
   patches = [
diff --git a/pkgs/by-name/le/lerc/package.nix b/pkgs/by-name/le/lerc/package.nix
index 2faf809da3f8..efc8ea40e8e5 100644
--- a/pkgs/by-name/le/lerc/package.nix
+++ b/pkgs/by-name/le/lerc/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Required to get the freebsd-ports patch to apply.
   # There seem to be inconsistent line endings in this project - just converting the patch doesn't work
   prePatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
-    ${buildPackages.dos2unix}/bin/dos2unix src/LercLib/fpl_EsriHuffman.cpp src/LercLib/fpl_Lerc2Ext.cpp
+    ${lib.getExe buildPackages.dos2unix} src/LercLib/fpl_EsriHuffman.cpp src/LercLib/fpl_Lerc2Ext.cpp
   '';
 
   patches = lib.optionals stdenv.hostPlatform.isFreeBSD [
diff --git a/pkgs/by-name/zx/zxtune/package.nix b/pkgs/by-name/zx/zxtune/package.nix
index a7a13cd6953b..1ba61105ab5e 100644
--- a/pkgs/by-name/zx/zxtune/package.nix
+++ b/pkgs/by-name/zx/zxtune/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
 
   prePatch = ''
     # update-vgm.patch : Hunk #1 FAILED at 18 (different line endings)
-    find 3rdparty/vgm/ -type f -exec ${dos2unix}/bin/dos2unix {} \;
+    find 3rdparty/vgm/ -type f -exec ${lib.getExe dos2unix} {} \;
   '';
   patches = [
     # fix https://hydra.nixos.org/build/317966891
diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
index 740bcb34f29d..9b15de0f38b7 100644
--- a/pkgs/development/python-modules/mip/default.nix
+++ b/pkgs/development/python-modules/mip/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
   # Source files have CRLF terminators, which make patch error out when supplied
   # with diffs made on *nix machines
   prePatch = ''
-    find . -type f -exec ${dos2unix}/bin/dos2unix {} \;
+    find . -type f -exec ${lib.getExe dos2unix} {} \;
   '';
 
   patches = [
