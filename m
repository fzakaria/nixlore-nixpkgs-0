From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_shapelib:_1.6.2_=E2=86=92_1.6.3?=
Date: Fri, 10 Apr 2026 17:43:14 +0000
Message-ID: <508696.patch.eadbefa672a6@nixpkgs.nixlore.dev>
In-Reply-To: <508696@nixpkgs.nixlore.dev>
References: <508696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508696/commits/eadbefa672a6780cab460132e6c72ca38b2eb9df
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shapelib/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sh/shapelib/package.nix b/pkgs/by-name/sh/shapelib/package.nix
index f202f6da2574..547a4f7da724 100644
--- a/pkgs/by-name/sh/shapelib/package.nix
+++ b/pkgs/by-name/sh/shapelib/package.nix
@@ -2,28 +2,17 @@
   lib,
   stdenv,
   fetchurl,
-  fetchDebianPatch,
 }:
 
 stdenv.mkDerivation rec {
   pname = "shapelib";
-  version = "1.6.2";
+  version = "1.6.3";
 
   src = fetchurl {
     url = "https://download.osgeo.org/shapelib/shapelib-${version}.tar.gz";
-    hash = "sha256-S3SjbO2U6ae+pAEVfmZK3cxb4lHn33+I1GdDYdoBLCE=";
+    hash = "sha256-P/Xq0Yym0v4knw6As2HhrWeCFlEVJo7UpYx4CmDB4Os=";
   };
 
-  patches = [
-    # Fix build with gcc 15
-    (fetchDebianPatch {
-      inherit pname version;
-      debianRevision = "1";
-      patch = "gcc-15.patch";
-      hash = "sha256-ubd8L2hxSAxTDiOSToVHGLHkpGOap5bnozdVdv9VgCQ=";
-    })
-  ];
-
   doCheck = true;
   preCheck = ''
     patchShebangs tests contrib/tests
