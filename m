From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hol: remove polyml override
Date: Mon, 13 Apr 2026 13:36:45 +0000
Message-ID: <509573.patch.72e026ff5f21@nixpkgs.nixlore.dev>
In-Reply-To: <509573@nixpkgs.nixlore.dev>
References: <509573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509573/commits/72e026ff5f215b21ba799b597211b033775b0123
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

polyml already has --enable-shared passed to the configure script by default
---
 pkgs/by-name/ho/hol/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
index 6cbaeeb78912..4b2597f2d1f6 100644
--- a/pkgs/by-name/ho/hol/package.nix
+++ b/pkgs/by-name/ho/hol/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  pkgs,
+  polyml,
   fetchurl,
   graphviz,
   fontconfig,
@@ -17,12 +17,6 @@ let
   longVersion = "kananaskis-${vnum}";
   holsubdir = "hol-${longVersion}";
   kernelFlag = if experimentalKernel then "--expk" else "--stdknl";
-
-  polymlEnableShared =
-    with pkgs;
-    lib.overrideDerivation polyml (attrs: {
-      configureFlags = [ "--enable-shared" ];
-    });
 in
 
 stdenv.mkDerivation {
@@ -34,7 +28,7 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [
-    polymlEnableShared
+    polyml
     graphviz
     fontconfig
     liberation_ttf
