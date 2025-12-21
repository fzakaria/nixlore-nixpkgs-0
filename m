From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xhtml1: modernize
Date: Sun, 21 Dec 2025 14:16:23 +0000
Message-ID: <472965.patch.4da432471f6c@nixpkgs.nixlore.dev>
In-Reply-To: <472965@nixpkgs.nixlore.dev>
References: <472965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472965/commits/4da432471f6c0fd3042ee15b2dedf0684b91c7e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b2f3cab8ce0d70fab471f8606a999be29e3c536)
---
 pkgs/by-name/xh/xhtml1/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xh/xhtml1/package.nix b/pkgs/by-name/xh/xhtml1/package.nix
index 6de0a0e3369d..4d13bd1624dc 100644
--- a/pkgs/by-name/xh/xhtml1/package.nix
+++ b/pkgs/by-name/xh/xhtml1/package.nix
@@ -1,17 +1,17 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchzip,
   libxml2,
 }:
 
 stdenv.mkDerivation {
   pname = "xhtml1";
-  version = "unstable-2002-08-01";
+  version = "0-unstable-2002-08-01";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://www.w3.org/TR/xhtml1/xhtml1.tgz";
-    sha256 = "0rr0d89i0z75qvjbm8il93bippx09hbmjwy0y2sj44n9np69x3hl";
+    hash = "sha256-Y/IZqFAPjRl5ol5hekCEmv6l4LEP0HUIuyxU/SPfC28=";
   };
 
   nativeBuildInputs = [ libxml2 ];
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
         eval a=($x)
         xmlcatalog --noout --add public "''${a[1]}" "''${a[2]}" $cat
     done
-  ''; # */
+  '';
 
   meta = {
     homepage = "https://www.w3.org/TR/xhtml1/";
