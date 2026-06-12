From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] neatvnc: 0.9.6 -> 1.0.0
Date: Fri, 12 Jun 2026 21:13:32 +0000
Message-ID: <531152.patch.258b6c00c604@nixpkgs.nixlore.dev>
In-Reply-To: <531152@nixpkgs.nixlore.dev>
References: <531152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531152/commits/258b6c00c604beb17f0ca45e1a6d241fdb83f998
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/any1/neatvnc/compare/v0.9.6...v1.0.0

Changelog: https://github.com/any1/neatvnc/releases/tag/v1.0.0
(cherry picked from commit 5b9438fa89e52b663f5188932f8b9472317b6683)
---
 pkgs/by-name/ne/neatvnc/package.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/neatvnc/package.nix b/pkgs/by-name/ne/neatvnc/package.nix
index 4acbb12b429a..4d0730f08e66 100644
--- a/pkgs/by-name/ne/neatvnc/package.nix
+++ b/pkgs/by-name/ne/neatvnc/package.nix
@@ -8,21 +8,25 @@
   aml,
   ffmpeg,
   gnutls,
+  libdrm,
   libjpeg_turbo,
   libgbm,
+  nettle,
   pixman,
   zlib,
+  python3,
+  openssl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neatvnc";
-  version = "0.9.6";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = "neatvnc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-VStlTsfXbFxTnRGdK1y7MLtCzxbHzraw5GGph3sS/kI=";
+    hash = "sha256-yEWNiazRxc8G7ToqOcTtCXEuBCgXO64v31Xx1YeOPCM=";
   };
 
   strictDeps = true;
@@ -37,17 +41,26 @@ stdenv.mkDerivation (finalAttrs: {
     aml
     ffmpeg
     gnutls
+    libdrm
     libjpeg_turbo
     libgbm
+    nettle
     pixman
     zlib
   ];
 
+  nativeCheckInputs = [
+    python3
+    openssl
+  ];
+
   mesonFlags = [
-    (lib.mesonBool "tests" true)
+    (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  __structuredAttrs = true;
 
   meta = {
     description = "VNC server library";
