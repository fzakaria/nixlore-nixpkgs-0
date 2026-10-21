From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dolphin-emu-primehack: fix build with fmt_12
Date: Wed, 21 Oct 2026 15:35:51 +0000
Message-ID: <576892.patch.28d2c9931a6c@nixpkgs.nixlore.dev>
In-Reply-To: <576892@nixpkgs.nixlore.dev>
References: <576892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576892/commits/28d2c9931a6c1dd1e9b4ac591ca81d29e9d440f2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index bd29c0d0111c..c1dc739ac7b4 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 
   # nativeBuildInputs
   cmake,
@@ -18,7 +19,6 @@
   enet,
   ffmpeg,
   fmt,
-  fmt_11,
   glslang,
   gtest,
   hidapi,
@@ -78,6 +78,8 @@ let
         '';
       };
 
+      patches = [ ];
+
       versionTestAttrs = {
         command = "${lib.getExe xvfb-run} dolphin-emu --version";
         version = finalAttrs.version;
@@ -113,6 +115,14 @@ let
         '';
       };
 
+      patches = [
+        (fetchpatch {
+          name = "fmt12.patch"; # https://github.com/dolphin-emu/dolphin/pull/14694
+          url = "https://github.com/dolphin-emu/dolphin/commit/8328469f5e48ba455d97ad15ebb9289170a662aa.patch";
+          hash = "sha256-Ua5UVOczVtovhJ2g9UdSq93jXEeP968wlaXBWaYwi/s=";
+        })
+      ];
+
       versionTestAttrs = {
         command = "dolphin-emu-primehack-nogui --version";
         version = "PrimeHack";
@@ -142,6 +152,7 @@ stdenv.mkDerivation (
       version
       src
       meta
+      patches
       ;
 
     postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
@@ -167,7 +178,7 @@ stdenv.mkDerivation (
       curl
       enet
       ffmpeg
-      (if isPrimehack then fmt_11 else fmt)
+      fmt
       glslang
       gtest
       hidapi
