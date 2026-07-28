From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamtinkerlaunch: yad 15 compat patch
Date: Tue, 28 Jul 2026 04:59:14 +0000
Message-ID: <546551.patch.6a236543258b@nixpkgs.nixlore.dev>
In-Reply-To: <546551@nixpkgs.nixlore.dev>
References: <546551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546551/commits/6a236543258b79ddb0ef87062111faee9c1ce1a2
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamtinkerlaunch/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steamtinkerlaunch/package.nix b/pkgs/by-name/st/steamtinkerlaunch/package.nix
index e6f25ff7f7d3..43f2ff2bb7f4 100644
--- a/pkgs/by-name/st/steamtinkerlaunch/package.nix
+++ b/pkgs/by-name/st/steamtinkerlaunch/package.nix
@@ -1,6 +1,7 @@
 {
   bash,
   fetchFromGitHub,
+  fetchpatch2,
   gawk,
   git,
   lib,
@@ -14,9 +15,9 @@
   wget,
   writeShellApplication,
   xdotool,
-  xwininfo,
-  xrandr,
   xprop,
+  xrandr,
+  xwininfo,
   yad,
 }:
 
@@ -31,6 +32,14 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-mCcxdm8odHvTt4aP58RHY6NkaUMmMbQesUtY6dvIvOc=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "yad-15-compat.patch";
+      url = "https://github.com/sonic2kk/steamtinkerlaunch/commit/7b5d45e64e2d98e6cbc09cac95140a411f48de53.patch?full_index=1";
+      hash = "sha256-BRtdcjZ1+NLe2aKRyd/VSQrHEg6x4qe63OFUShjT5go=";
+    })
+  ];
+
   passthru.updateScript = unstableGitUpdater {
     tagPrefix = "v";
   };
@@ -115,6 +124,7 @@ stdenvNoCC.mkDerivation {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
       surfaceflinger
+      RoGreat
     ];
     platforms = lib.platforms.linux;
   };
