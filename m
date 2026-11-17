From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] phpExtensions.rrd: 2.0.3 -> 2.0.4
Date: Tue, 17 Nov 2026 15:26:41 +0000
Message-ID: <589556.patch.2f7eb6a7bbae@nixpkgs.nixlore.dev>
In-Reply-To: <589556@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556/commits/2f7eb6a7bbae4fc7de494e0cb766c1f088d79bc0
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/rrd/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/php-packages/rrd/default.nix b/pkgs/development/php-packages/rrd/default.nix
index 030d946a5f27..b651a897ab41 100644
--- a/pkgs/development/php-packages/rrd/default.nix
+++ b/pkgs/development/php-packages/rrd/default.nix
@@ -4,14 +4,13 @@
   php,
   pkg-config,
   rrdtool,
-  fetchpatch,
 }:
 
 buildPecl {
   pname = "rrd";
 
-  version = "2.0.3";
-  hash = "sha256-pCFh5YzcioU7cs/ymJidy96CsPdkVt1ZzgKFTJK3MPc=";
+  version = "2.0.4";
+  hash = "sha256-/qEDdFHHI2cKSPHb2vmov1GnbKo9Nhy1ujsDZ70fLPs=";
 
   buildInputs = [
     rrdtool
@@ -21,14 +20,6 @@ buildPecl {
     pkg-config
   ];
 
-  patches = [
-    # PHP 8.5 compatibility patch
-    (fetchpatch {
-      url = "https://github.com/php/pecl-processing-rrd/pull/4/commits/dd4856dc89499a0141b1710e791f0e1096c7b244.patch";
-      hash = "sha256-ES+cMhMBUubFB5TpTZzzKKfEK2cY737z7zCuNy4XF8Y=";
-    })
-  ];
-
   # Fix GCC 14 build.
   # from incompatible pointer type [-Wincompatible-pointer-types
   env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
