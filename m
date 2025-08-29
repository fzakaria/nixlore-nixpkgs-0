From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_zulip:_5.12.0_=E2=86=92_5.12.1?=
Date: Fri, 29 Aug 2025 22:50:56 +0000
Message-ID: <438414.patch.4229d6161cf1@nixpkgs.nixlore.dev>
In-Reply-To: <438414@nixpkgs.nixlore.dev>
References: <438414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438414/commits/4229d6161cf158daf17482ae798abd8d9e62bd54
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 593320dbd154b081a2d22cc25432fb1d91a3aa1a)
---
 pkgs/by-name/zu/zulip/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
index 405842b94574..0ed9a5429972 100644
--- a/pkgs/by-name/zu/zulip/package.nix
+++ b/pkgs/by-name/zu/zulip/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   buildNpmPackage,
   python3,
-  electron_35,
+  electron_37,
   makeDesktopItem,
   makeShellWrapper,
   copyDesktopItems,
@@ -11,16 +11,17 @@
 
 buildNpmPackage rec {
   pname = "zulip";
-  version = "5.12.0";
+  version = "5.12.1";
 
   src = fetchFromGitHub {
     owner = "zulip";
     repo = "zulip-desktop";
     tag = "v${version}";
-    hash = "sha256-YDb69tJCR58DARssnZgdVxtRpR8vHsawCTv7kQ56y+8=";
+    hash = "sha256-YuiPf/ciSm0nBlF8U55EkPSTz+RI148QKOFv6FmYRD0=";
   };
 
-  npmDepsHash = "sha256-MKKN6prUdWaHm27GybdbswDMNJH0xVffXsT2ZwroOHI=";
+  npmDepsHash = "sha256-RNXhDV0b1FZglIS5UsTn6YboJ4Au1/CZVtRz1BvcP2E=";
+  makeCacheWritable = true;
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
@@ -37,8 +38,8 @@ buildNpmPackage rec {
     runHook preBuild
 
     npm run pack -- \
-      -c.electronDist=${electron_35}/libexec/electron \
-      -c.electronVersion=${electron_35.version}
+      -c.electronDist=${electron_37}/libexec/electron \
+      -c.electronVersion=${electron_37.version}
 
     runHook postBuild
   '';
@@ -51,7 +52,7 @@ buildNpmPackage rec {
 
     install -m 444 -D app/resources/zulip.png $out/share/icons/hicolor/512x512/apps/zulip.png
 
-    makeShellWrapper '${lib.getExe electron_35}' "$out/bin/zulip" \
+    makeShellWrapper '${lib.getExe electron_37}' "$out/bin/zulip" \
       --add-flags "$out/share/lib/zulip/app.asar" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-wayland-ime=true}}" \
       --inherit-argv0
