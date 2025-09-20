From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postprocessd: add missing libjpeg dependency
Date: Sat, 20 Sep 2025 14:33:11 +0000
Message-ID: <444654.patch.da2831a3e260@nixpkgs.nixlore.dev>
In-Reply-To: <444654@nixpkgs.nixlore.dev>
References: <444654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444654/commits/da2831a3e2603a6f169c73e29ff31f629d131558
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got broken recently but I didn't manage to bisect it.
---
 pkgs/by-name/po/postprocessd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/postprocessd/package.nix b/pkgs/by-name/po/postprocessd/package.nix
index 5545534a02cc..446aa7bde449 100644
--- a/pkgs/by-name/po/postprocessd/package.nix
+++ b/pkgs/by-name/po/postprocessd/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromSourcehut,
   libexif,
+  libjpeg,
   libraw,
   libtiff,
   meson,
@@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libexif
+    libjpeg
     libraw
     libtiff
     opencv4
