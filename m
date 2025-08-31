From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keyguard: fixed missing libGL
Date: Sun, 31 Aug 2025 08:19:22 +0000
Message-ID: <438829.patch.33525ac72b7a@nixpkgs.nixlore.dev>
In-Reply-To: <438829@nixpkgs.nixlore.dev>
References: <438829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438829/commits/33525ac72b7a230442f388207ecf45a719794935
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 69436ec8e410..3edb0ffc9d5d 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -15,6 +15,8 @@
   alsa-lib,
   makeDesktopItem,
   copyDesktopItems,
+  libglvnd,
+  autoPatchelfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     gradle
     jdk17
     copyDesktopItems
+    autoPatchelfHook
   ];
 
   buildInputs = [
@@ -65,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     cups
     lcms2
     alsa-lib
+    libglvnd
   ];
 
   doCheck = false;
