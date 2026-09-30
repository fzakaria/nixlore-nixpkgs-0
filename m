From: "pixel" <edwardoliverthomas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torcs: 1.3.9 -> 1.3.10
Date: Wed, 30 Sep 2026 21:35:13 +0000
Message-ID: <568788.patch.982902f644e7@nixpkgs.nixlore.dev>
In-Reply-To: <568788@nixpkgs.nixlore.dev>
References: <568788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568788/commits/982902f644e75e8d442d71c1498a7d4d0419a797
X-GitHub-Login: pixel-87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torcs/without-data.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/torcs/without-data.nix b/pkgs/by-name/to/torcs/without-data.nix
index 07a10262b220..aa0249aad0e7 100644
--- a/pkgs/by-name/to/torcs/without-data.nix
+++ b/pkgs/by-name/to/torcs/without-data.nix
@@ -25,17 +25,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "torcs-without-data";
-  version = "1.3.9";
+  version = "1.3.10";
 
   src = fetchurl {
     url = "mirror://sourceforge/torcs/all-in-one/${finalAttrs.version}/torcs-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-+caehtKQKVRnRRsB14ONhQBbphNkSm/oo/hafGoDzUw=";
+    sha256 = "sha256-odQQNf5ip+jbAZHxNhXnymiUVEn4v2ohYdF6/y/+iis=";
   };
 
   patches = [
     (fetchpatch {
       url = "https://salsa.debian.org/games-team/torcs/raw/fb0711c171b38c4648dc7c048249ec20f79eb8e2/debian/patches/format-argument.patch";
-      sha256 = "04advcx88yh23ww767iysydzhp370x7cqp2wf9hk2y1qvw7mxsja";
+      sha256 = "sha256-9tVBdVxk6YU4CXK633jYakq8BkDFx40bEjOBOhN/46g=";
+      postFetch = ''
+        sed -i 's/\r$//' "$out"
+      '';
     })
   ];
 
