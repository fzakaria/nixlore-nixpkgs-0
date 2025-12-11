From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neowall: 0.4.2 -> 0.4.3
Date: Thu, 11 Dec 2025 20:31:19 +0000
Message-ID: <469964.patch.0518df0bdf45@nixpkgs.nixlore.dev>
In-Reply-To: <469964@nixpkgs.nixlore.dev>
References: <469964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469964/commits/0518df0bdf45b9d5068aaf76368a41a40f8dd103
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neowall/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
index 34d8f0b9c9b6..b5baa329fa86 100644
--- a/pkgs/by-name/ne/neowall/package.nix
+++ b/pkgs/by-name/ne/neowall/package.nix
@@ -5,22 +5,25 @@
   lib,
   libglvnd,
   mesa,
+  libX11,
+  libXrandr,
   libpng,
   libjpeg,
   wayland,
   wayland-scanner,
+  wayland-protocols,
   versionCheckHook,
 }:
 
-stdenv.mkDerivation (finallAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "neowall";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "1ay1";
     repo = "neowall";
-    tag = "v${finallAttrs.version}";
-    hash = "sha256-q/M79ol4l4YIsewP50/6I2C5zKmF1Bc4mgIC896qxPY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Wt9sNuUO2IIXlQAanDsWNjbqAaUH/jCzPoQYokl36OU=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +33,10 @@ stdenv.mkDerivation (finallAttrs: {
 
   buildInputs = [
     wayland
+    wayland-protocols
     mesa
+    libX11
+    libXrandr
     libglvnd
     libpng
     libjpeg
@@ -45,7 +51,7 @@ stdenv.mkDerivation (finallAttrs: {
   versionCheckProgramArg = "--version";
 
   meta = {
-    changelog = "https://github.com/1ay1/neowall/releases/tag/${finallAttrs.src.tag}";
+    changelog = "https://github.com/1ay1/neowall/releases/tag/${finalAttrs.src.tag}";
     description = "GPU shader wallpapers for Wayland";
     homepage = "https://github.com/1ay1/neowall";
     license = lib.licenses.mit;
