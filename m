From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] globulation2: fix build with boost 1.89
Date: Wed, 18 Mar 2026 22:18:04 +0000
Message-ID: <501161.patch.884047a20ff3@nixpkgs.nixlore.dev>
In-Reply-To: <501161@nixpkgs.nixlore.dev>
References: <501161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501161/commits/884047a20ff3513c8b42823a781f8d87e9210cf8
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/globulation2/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gl/globulation2/package.nix b/pkgs/by-name/gl/globulation2/package.nix
index 9f4035bd64f2..b1a210712b32 100644
--- a/pkgs/by-name/gl/globulation2/package.nix
+++ b/pkgs/by-name/gl/globulation2/package.nix
@@ -43,19 +43,15 @@ stdenv.mkDerivation rec {
       sha256 = "0017xg5agj3dy0hx71ijdcrxb72bjqv7x6aq7c9zxzyyw0mkxj0k";
     })
     (fetchpatch {
-      url = "https://sources.debian.org/data/main/g/glob2/0.9.4.4-6/debian/patches/10_pthread_underlinkage.patch";
+      url = "https://sources.debian.org/data/main/g/glob2/0.9.4.4-11/debian/patches/10_pthread_underlinkage.patch";
       sha256 = "sha256-L9POADlkgQbUQEUmx4s3dxXG9tS0w2IefpRGuQNRMI0=";
     })
     (fetchpatch {
-      url = "https://sources.debian.org/data/main/g/glob2/0.9.4.4-6/debian/patches/link-boost-system.patch";
-      sha256 = "sha256-ne6F2ZowB+TUmg3ePuUoPNxXI0ZJC6HEol3oQQHJTy4=";
+      url = "https://sources.debian.org/data/main/g/glob2/0.9.4.4-11/debian/patches/scons.patch";
+      sha256 = "sha256-kHuFQCmkCkogqK6vfHKGYeZrMvsdQ7h8B3CcCtjLr50=";
     })
     (fetchpatch {
-      url = "https://sources.debian.org/data/main/g/glob2/0.9.4.4-6/debian/patches/scons.patch";
-      sha256 = "sha256-Gah7SoVcd/Aljs0Nqo3YF0lZImUWtrGM4HbbQ4yrhHU=";
-    })
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/g/glob2/0.9.4.4-6/debian/patches/boost-1.69.patch";
+      url = "https://sources.debian.org/data/main/g/glob2/0.9.4.4-11/debian/patches/boost-1.69.patch";
       sha256 = "sha256-D7agFR4uyIHxQz690Q8EHPF+rTEoiGUpgkm7r5cL5SI=";
     })
   ];
@@ -77,6 +73,7 @@ stdenv.mkDerivation rec {
     scons
     bsdiff # bspatch
   ];
+
   buildInputs = [
     libGLU
     libGL
@@ -98,8 +95,6 @@ stdenv.mkDerivation rec {
     "DATADIR=${placeholder "out"}/share/globulation2/glob2"
   ];
 
-  env.NIX_LDFLAGS = "-lboost_system";
-
   meta = {
     description = "RTS without micromanagement";
     mainProgram = "glob2";
