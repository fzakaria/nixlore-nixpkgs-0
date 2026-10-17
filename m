From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stats: 3.0.17 -> 3.0.21
Date: Sat, 17 Oct 2026 12:45:46 +0000
Message-ID: <575242.patch.65ffa78a2d28@nixpkgs.nixlore.dev>
In-Reply-To: <575242@nixpkgs.nixlore.dev>
References: <575242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575242/commits/65ffa78a2d28d71b20794017ac917beadc0de645
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 3.0.18, Stats requests location authorization to show the
connected Wi-Fi network name
(https://github.com/exelban/stats/releases/tag/v3.0.18):

> fix: fixed missing Wi-Fi names by requesting Location access [...]

That request requires the location usage descriptions in Info.plist.
Upstream added them to its own Info.plist, but this package writes a
hand-maintained copy of it, so the keys are copied over by hand here.

The real fix is to build from upstream's Info.plist so new keys come
along automatically, which
https://github.com/NixOS/nixpkgs/pull/542371 does.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/st/stats/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index 796a46ddeefc..764252857e45 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -62,6 +62,8 @@ let
       };
       NSBluetoothAlwaysUsageDescription = "This permission allows obtaining battery level of Bluetooth devices";
       NSHumanReadableCopyright = "Copyright © 2020 Serhiy Mytrovtsiy. All rights reserved.";
+      NSLocationUsageDescription = "This permission allows displaying the connected Wi-Fi network name and BSSID.";
+      NSLocationWhenInUseUsageDescription = "This permission allows displaying the connected Wi-Fi network name and BSSID.";
       NSPrincipalClass = "NSApplication";
       NSUserNotificationAlertStyle = "alert";
       TeamId = "RP2S87B72W";
@@ -69,7 +71,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stats";
-  version = "3.0.17";
+  version = "3.0.21";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -78,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "exelban";
     repo = "Stats";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PpifztjKCuRQ6uvsvf78hh04yyRhDvjPAw+Bjug0mLg=";
+    hash = "sha256-3WG3pJAnipuWA8+hcpBBsBuIXPraODXqe6bwGSX7+Zo=";
   };
 
   nativeBuildInputs = [
