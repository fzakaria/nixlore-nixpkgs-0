From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-lotus: 3.6.0 -> 4.0.1
Date: Sat, 03 Oct 2026 22:00:32 +0000
Message-ID: <569978.patch.e287fd053279@nixpkgs.nixlore.dev>
In-Reply-To: <569978@nixpkgs.nixlore.dev>
References: <569978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569978/commits/e287fd053279fdee138c0b1bbf1ca0520be16ec8
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-lotus/package.nix | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-lotus/package.nix b/pkgs/by-name/fc/fcitx5-lotus/package.nix
index 5d028783ee65..029417884727 100644
--- a/pkgs/by-name/fc/fcitx5-lotus/package.nix
+++ b/pkgs/by-name/fc/fcitx5-lotus/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   acl,
-  buildGoModule,
   cmake,
   fcitx5,
   fetchFromGitHub,
@@ -30,27 +29,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-lotus";
-  version = "3.6.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "LotusInputMethod";
     repo = "fcitx5-lotus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q0NT54HFH3grCppiWR00taATOSUv7t3PEaTlbcIehlg=";
-    fetchSubmodules = true;
+    hash = "sha256-dUJO/iemfSUiSgqgdl5tsjnjIy1mKyOzqhK9H4IJXK4=";
   };
 
-  vendorDir = finalAttrs.passthru."go-modules";
-
   passthru = {
-    "go-modules" =
-      (buildGoModule {
-        pname = "fcitx5-lotus-go-modules";
-        inherit (finalAttrs) version src;
-        modRoot = "bamboo";
-        vendorHash = "sha256-p9YpDSRtOkYa6cZHzWOfcYKaFb5LXXfXXnQo9xTEnWI=";
-      }).goModules;
-
     updateScript = nix-update-script { };
   };
 
@@ -85,9 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = ''
     export GOCACHE=$TMPDIR/go-cache
     export GOPATH=$TMPDIR/go
-
-    rm -rf bamboo/vendor
-    cp -r $vendorDir bamboo/vendor
   '';
 
   postPatch = ''
@@ -125,7 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/LotusInputMethod/fcitx5-lotus";
     license = with lib.licenses; [
       gpl3Plus
-      lgpl21Plus
     ];
     maintainers = with lib.maintainers; [
       imcvampire
