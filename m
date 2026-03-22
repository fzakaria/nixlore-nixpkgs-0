From: "Danylo Kondratiev" <danylo@posteo.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] guile-srfi-180: 0-unstable-2023-06-04 -> 0-unstable-2025-08-11
Date: Sun, 22 Mar 2026 10:45:16 +0000
Message-ID: <502169.patch.3f969bd1fe7b@nixpkgs.nixlore.dev>
In-Reply-To: <502169@nixpkgs.nixlore.dev>
References: <502169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502169/commits/3f969bd1fe7bf894cf9787c3cbc754289a584050
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-srfi-180/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gu/guile-srfi-180/package.nix b/pkgs/by-name/gu/guile-srfi-180/package.nix
index b54e95958d69..a6c7094fb65b 100644
--- a/pkgs/by-name/gu/guile-srfi-180/package.nix
+++ b/pkgs/by-name/gu/guile-srfi-180/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation {
   pname = "guile-srfi-180";
-  version = "0-unstable-2023-06-04";
+  version = "0-unstable-2025-08-11";
 
   src = fetchFromCodeberg {
     owner = "rgherdt";
     repo = "srfi";
-    rev = "e598c28eb78e9c3e44f5c3c3d997ef28abb6f32e";
-    hash = "sha256-kvM2v/nDou0zee4+qcO5yN2vXt2y3RUnmKA5S9iKFE0=";
+    rev = "1f78a684e73c8d82fdd116716e341bc177e8d229";
+    hash = "sha256-mVIAg3QrH6+0VFWZ22KHGhxMn8lRYHj154b7YQf+maE=";
   };
 
   strictDeps = true;
@@ -46,8 +46,7 @@ stdenv.mkDerivation {
     mkdir -p $site_dir/srfi
     cp $src/srfi/srfi-180.scm $site_dir/srfi
     cp -R $src/srfi/srfi-180/ $site_dir/srfi
-    cp -R $src/srfi/180/ $site_dir/srfi
-    guild compile -x "sld" --r7rs $site_dir/srfi/srfi-180/helpers.sld -o $lib_dir/srfi/srfi-180/helpers.go
+    guild compile --r7rs $site_dir/srfi/srfi-180/helpers.scm -o $lib_dir/srfi/srfi-180/helpers.go
     guild compile --r7rs $site_dir/srfi/srfi-180.scm -o $lib_dir/srfi/srfi-180.go
 
     runHook postBuild
