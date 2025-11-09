From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenmus: 6.0.1 -> 6.0.1-unstable-2025-09-15
Date: Sun, 09 Nov 2025 00:29:18 +0000
Message-ID: <459910.patch.b23c04b1b1a8@nixpkgs.nixlore.dev>
In-Reply-To: <459910@nixpkgs.nixlore.dev>
References: <459910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459910/commits/b23c04b1b1a8196976368bf01e54277a67e63fdd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bump fixes a build failure triggered by new freetype with:
https://github.com/lenmus/lenmus/pull/159
---
 pkgs/by-name/le/lenmus/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/le/lenmus/package.nix b/pkgs/by-name/le/lenmus/package.nix
index 3854ac3ef3b8..076eb9501d88 100644
--- a/pkgs/by-name/le/lenmus/package.nix
+++ b/pkgs/by-name/le/lenmus/package.nix
@@ -23,23 +23,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lenmus";
-  version = "6.0.1";
+  version = "6.0.1-unstable-2025-09-15";
 
   src = fetchFromGitHub {
     owner = "lenmus";
     repo = "lenmus";
-    rev = "Release_${finalAttrs.version}";
-    hash = "sha256-qegOAc6vs2+6VViDHVjv0q+qjLZyTT7yPF3hFpTt5zE=";
+    rev = "113787fe4d755e7e406b5ea4bd2cfb9eae0e56a3";
+    hash = "sha256-tDvSgdeFx5xEjExnDhoXgvuvk7+oEPgbt4DJajckvLc=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "bump-cmake-minimum-required-version.patch";
-      url = "https://github.com/lenmus/lenmus/commit/cc250ca4ce9a90d8dddb0fc359c5a80609cdafcb.patch";
-      hash = "sha256-aP+ooaSi6vHk+g1XftfjZ39zAgYts1vOCqZWWZhJ+G8=";
-    })
-  ];
-
   env = {
     NIX_CFLAGS_COMPILE = "-fpermissive";
   };
