From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] requireFile: don't perform Bash expansion
Date: Fri, 10 Apr 2026 16:25:58 +0000
Message-ID: <508672.patch.b3981c089675@nixpkgs.nixlore.dev>
In-Reply-To: <508672@nixpkgs.nixlore.dev>
References: <508672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508672/commits/b3981c089675691f4e805a37c67fe39673744b57
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When printing the error message with instructions to manually obtain a
fixed-output derivation using requireFile, print the string as escaped
using `escapeShellArg`, rather than using a here-doc where Bash
expansion will be performed.

This permits passing instructions that contain characters that Bash
would normally expand without needing to escape them (or even know that
they need escaping from Bash), for example instructions referencing
`$PWD`.

Document this in the current release notes, and update existing
requireFile calls that perform this now-unnecessary escaping.  In
passing, fix up a couple of minor message errors.
---
 doc/release-notes/rl-2605.section.md                     | 2 ++
 nixos/modules/services/games/quake3-server.nix           | 4 ++--
 .../networking/remote/citrix-workspace/generic.nix       | 2 +-
 pkgs/build-support/trivial-builders/default.nix          | 9 +--------
 pkgs/by-name/an/andyetitmoves/package.nix                | 4 ++--
 pkgs/by-name/dx/dxx-rebirth/assets.nix                   | 2 +-
 pkgs/by-name/ke/keeperrl/package.nix                     | 2 +-
 pkgs/by-name/ki/kinect-audio-setup/package.nix           | 2 +-
 pkgs/by-name/si/silverfort-client/package.nix            | 2 +-
 pkgs/by-name/uq/uqm/3dovideo.nix                         | 2 +-
 pkgs/by-name/wo/worldofgoo/package.nix                   | 2 +-
 pkgs/games/vessel/default.nix                            | 2 +-
 pkgs/os-specific/linux/displaylink/default.nix           | 4 ++--
 13 files changed, 17 insertions(+), 22 deletions(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 2e5d9f73d444..4437c5446b8c 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -105,6 +105,8 @@
 
 - `nodePackages.wavedrom-cli` has been removed, as it was unmaintained within nixpkgs.
 
+- `requireFile` now treats any `message` or `url` argument as a literal string, rather than subjecting it to Bash here-doc expansion.  This allows including strings like `$PWD` in the message without needing to know about and handle the undocumented Bash expansion.
+
 - `nodePackages.browserify` has been removed, as it was unmaintained within nixpkgs.
 
 - `nodePackages.sass` has been removed, as it was unmaintained within nixpkgs.
diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
index a0090f68afc9..9a94ce2293db 100644
--- a/nixos/modules/services/games/quake3-server.nix
+++ b/nixos/modules/services/games/quake3-server.nix
@@ -34,8 +34,8 @@ let
       cp baseq3/pak*.pk3 /tmp/baseq3
       nix-store --add-fixed sha256 --recursive /tmp/baseq3
 
-      Alternatively you can set services.quake3-server.baseq3 to a path and copy the baseq3 directory into
-      $services.quake3-server.baseq3/.q3a/
+      Alternatively you can set services.quake3-server.baseq3 to a path and
+      copy the baseq3 directory into the .q3a subdirectory of that path.
     '';
   };
 
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 8740190ada02..0409ad8724bc 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -139,7 +139,7 @@ stdenv.mkDerivation rec {
       Once you have downloaded the file, please use the following command and re-run the
       installation:
 
-      nix-prefetch-url file://\$PWD/${name}
+      nix-prefetch-url file://$PWD/${name}
     '';
   };
 
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 9218cf846a91..94b7d04e0d22 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -928,14 +928,7 @@ rec {
         outputHash = hash_;
         preferLocalBuild = true;
         builder = writeScript "restrict-message" ''
-          source ${stdenvNoCC}/setup
-          cat <<_EOF_
-
-          ***
-          ${msg}
-          ***
-
-          _EOF_
+          printf '%s' ${lib.escapeShellArg msg}
           exit 1
         '';
       }
diff --git a/pkgs/by-name/an/andyetitmoves/package.nix b/pkgs/by-name/an/andyetitmoves/package.nix
index 5f680c234fd9..a6da25d3f3d8 100644
--- a/pkgs/by-name/an/andyetitmoves/package.nix
+++ b/pkgs/by-name/an/andyetitmoves/package.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation rec {
           message = ''
             We cannot download the commercial version automatically, as you require a license.
             Once you bought a license, you need to add your downloaded version to the nix store.
-            You can do this by using "nix-prefetch-url file:///\$PWD/${commercialName}" in the
-            directory where yousaved it.
+            You can do this by using "nix-prefetch-url file:///$PWD/${commercialName}" in the
+            directory where you saved it.
           '';
           name = commercialName;
           sha256 =
diff --git a/pkgs/by-name/dx/dxx-rebirth/assets.nix b/pkgs/by-name/dx/dxx-rebirth/assets.nix
index 7a3600dbdb7d..35c2e2b23293 100644
--- a/pkgs/by-name/dx/dxx-rebirth/assets.nix
+++ b/pkgs/by-name/dx/dxx-rebirth/assets.nix
@@ -23,7 +23,7 @@ let
           Once you have downloaded the file, please use the following command and re-run the
           installation:
 
-          nix-prefetch-url file://\$PWD/${name}
+          nix-prefetch-url file://$PWD/${name}
         '';
       };
 
diff --git a/pkgs/by-name/ke/keeperrl/package.nix b/pkgs/by-name/ke/keeperrl/package.nix
index 370f0390c0ea..91f08b1e74d3 100644
--- a/pkgs/by-name/ke/keeperrl/package.nix
+++ b/pkgs/by-name/ke/keeperrl/package.nix
@@ -38,7 +38,7 @@ let
 
       Then add this archive to the nix store with
 
-      "nix-prefetch-url file://\$PWD/${name}".
+      "nix-prefetch-url file://$PWD/${name}".
     '';
     sha256 = "0115pxdzdyma2vicxgr0j21pp82gxdyrlj090s8ihp0b50f0nlll";
   };
diff --git a/pkgs/by-name/ki/kinect-audio-setup/package.nix b/pkgs/by-name/ki/kinect-audio-setup/package.nix
index 16c26dfd17a8..7c72cb2a5d84 100644
--- a/pkgs/by-name/ki/kinect-audio-setup/package.nix
+++ b/pkgs/by-name/ki/kinect-audio-setup/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
       In order to install the Kinect Audio Firmware, you need to download the
       non-redistributable firmware from Microsoft.
       The firmware is available at ${firmwareUrl} and the license at ${licenseUrl} .
-      Save the file as UACFirmware and use "nix-prefetch-url file://\$PWD/UACFirmware" to
+      Save the file as UACFirmware and use "nix-prefetch-url file://$PWD/UACFirmware" to
       add it to the Nix store.
     '';
   };
diff --git a/pkgs/by-name/si/silverfort-client/package.nix b/pkgs/by-name/si/silverfort-client/package.nix
index 345a1b162176..f1ef20c29db6 100644
--- a/pkgs/by-name/si/silverfort-client/package.nix
+++ b/pkgs/by-name/si/silverfort-client/package.nix
@@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     message = ''
       Due to the commercial license of Silverfort, Nix is unable to download
       Silverfort automatically. Please download ${name} manually and add it
-      to the Nix store using \`nix-prefetch-url file:///\$PWD/${name}\`.
+      to the Nix store using `nix-prefetch-url file:///$PWD/${name}`.
       It is recommended to add this file to the garbage collector root
       to prevent grabage collection.
     '';
diff --git a/pkgs/by-name/uq/uqm/3dovideo.nix b/pkgs/by-name/uq/uqm/3dovideo.nix
index 78b42ae2c1df..a4a1a5179701 100644
--- a/pkgs/by-name/uq/uqm/3dovideo.nix
+++ b/pkgs/by-name/uq/uqm/3dovideo.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation {
       The reason for this is because the 3DO uses its own proprietary disk
       format.
 
-      Save the file as videos.tar and use "nix-prefetch-url file://\$PWD/${name}" to
+      Save the file as videos.tar and use "nix-prefetch-url file://$PWD/${name}" to
       add it to the Nix store.
 
       [*] ${helper}/bin/uqm3donix CDIMAGE ${name}
diff --git a/pkgs/by-name/wo/worldofgoo/package.nix b/pkgs/by-name/wo/worldofgoo/package.nix
index ef45a8a8d7c7..6b9f661c9cb9 100644
--- a/pkgs/by-name/wo/worldofgoo/package.nix
+++ b/pkgs/by-name/wo/worldofgoo/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   helpMsg = ''
     We cannot download the full version automatically, as you require a license.
     Once you have bought a license, you need to add your downloaded version to the nix store.
-    You can do this by using "nix-prefetch-url file://\$PWD/${pname}.Linux.${version}.sh"
+    You can do this by using "nix-prefetch-url file://$PWD/${pname}.Linux.${version}.sh"
     in the directory where you saved it.
   '';
 
diff --git a/pkgs/games/vessel/default.nix b/pkgs/games/vessel/default.nix
index 5de04c1de709..8e49a812500c 100644
--- a/pkgs/games/vessel/default.nix
+++ b/pkgs/games/vessel/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   goBuyItNow = ''
     We cannot download the full version automatically, as you require a license.
     Once you bought a license, you need to add your downloaded version to the nix store.
-    You can do this by using "nix-prefetch-url file://\$PWD/vessel-${version}-bin" in the
+    You can do this by using "nix-prefetch-url file://$PWD/vessel-${version}-bin" in the
     directory where you saved it.
   '';
 
diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
index e6b58bf48bdb..980e59b2bf57 100644
--- a/pkgs/os-specific/linux/displaylink/default.nix
+++ b/pkgs/os-specific/linux/displaylink/default.nix
@@ -43,8 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
       Once you have downloaded the file, please use the following
       commands and re-run the installation:
 
-      mv \$PWD/"DisplayLink USB Graphics Software for Ubuntu6.2-EXE.zip" \$PWD/${name}
-      nix-prefetch-url file://\$PWD/${name}
+      mv $PWD/"DisplayLink USB Graphics Software for Ubuntu6.2-EXE.zip" $PWD/${name}
+      nix-prefetch-url file://$PWD/${name}
 
       Alternatively, you can use the following command to download the
       file directly:
