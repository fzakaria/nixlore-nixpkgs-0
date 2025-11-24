From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtest86plus: 7.20 -> 8.00
Date: Mon, 24 Nov 2025 11:19:23 +0000
Message-ID: <464539.patch.1b8d3c5ac1a4@nixpkgs.nixlore.dev>
In-Reply-To: <464539@nixpkgs.nixlore.dev>
References: <464539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464539/commits/1b8d3c5ac1a4e6e5fbbb5523f46b3cd572fe9bf9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now one combined binary that runs in both legacy and EFI mode.
---
 pkgs/by-name/me/memtest86plus/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/memtest86plus/package.nix b/pkgs/by-name/me/memtest86plus/package.nix
index 204583493b7a..0822e4605e21 100644
--- a/pkgs/by-name/me/memtest86plus/package.nix
+++ b/pkgs/by-name/me/memtest86plus/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "memtest86+";
-  version = "7.20";
+  version = "8.00";
 
   src = fetchFromGitHub {
     owner = "memtest86plus";
     repo = "memtest86plus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JZ6feyk66DLKEnugc+yXN4KckQrCTMNqQL4TvCTw1EU=";
+    hash = "sha256-7oOe35TI+H8Nox2VJMrdoMGyTxzrJzebBH+DLanXtpo=";
   };
 
   # Binaries are booted directly by BIOS/UEFI or bootloader
@@ -20,14 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
   dontPatchELF = true;
   dontStrip = true;
 
-  passthru.efi = "${finalAttrs.finalPackage}/memtest.efi";
+  passthru.efi = "${finalAttrs.finalPackage}/mt86plus.efi";
 
   preBuild = ''
-    cd ${if stdenv.hostPlatform.isi686 then "build32" else "build64"}
+    cd build/${if stdenv.hostPlatform.isi686 then "i586" else "x86_64"}
   '';
 
   installPhase = ''
-    install -Dm0444 -t $out/ memtest.bin memtest.efi
+    install -Dm0444 mt86plus $out/mt86plus.efi
   '';
 
   meta = {
