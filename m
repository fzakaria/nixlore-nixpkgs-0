From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] optar: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:20:45 +0000
Message-ID: <600698.patch.a3ff3ca106ea@nixpkgs.nixlore.dev>
In-Reply-To: <600698@nixpkgs.nixlore.dev>
References: <600698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600698/commits/a3ff3ca106ea08ac50a39f4ae0082b0115a20cb5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/optar/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/optar/package.nix b/pkgs/by-name/op/optar/package.nix
index be57552c56d0..25ed113c0350 100644
--- a/pkgs/by-name/op/optar/package.nix
+++ b/pkgs/by-name/op/optar/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   imagemagick,
   libpng,
 }:
@@ -15,7 +16,13 @@ stdenv.mkDerivation {
     sha256 = "10lr31k3xfcpa6vxkbl3abph7j3gks2210489khnnzmhmfdnm1a4";
   };
 
-  buildInputs = [ libpng ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebang of pgm2ps
+    libpng
+  ];
 
   enableParallelBuilding = true;
 
