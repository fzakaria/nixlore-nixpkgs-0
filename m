From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verilator: 5.040 -> 5.044
Date: Thu, 22 Jan 2026 09:57:54 +0000
Message-ID: <482634.patch.8f56e3ccb2a0@nixpkgs.nixlore.dev>
In-Reply-To: <482634@nixpkgs.nixlore.dev>
References: <482634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482634/commits/8f56e3ccb2a071232fedc111ffbafcbcfadafe41
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verilator/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ve/verilator/package.nix b/pkgs/by-name/ve/verilator/package.nix
index b7711b0551cc..6447dcf6ce70 100644
--- a/pkgs/by-name/ve/verilator/package.nix
+++ b/pkgs/by-name/ve/verilator/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   perl,
   flex,
   bison,
@@ -20,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "verilator";
-  version = "5.040";
+  version = "5.044";
 
   # Verilator gets the version from this environment variable
   # if it can't do git describe while building.
@@ -30,17 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "verilator";
     repo = "verilator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S+cDnKOTPjLw+sNmWL3+Ay6+UM8poMadkyPSGd3hgnc=";
+    hash = "sha256-z3jYNzhnZ+OocDAbmsRBWHNNPXLLvExKK1TLDi9JzPQ=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "clang-V3hash-overload-fix.patch";
-      url = "https://github.com/verilator/verilator/commit/2aa260a03b67d3fe86bc64b8a59183f8dc21e117.patch";
-      hash = "sha256-waUsctWiAMG3lCpQi+VUUZ7qMw/kJGu/wNXPHZGuAoU=";
-    })
-  ];
-
   enableParallelBuilding = true;
   buildInputs = [
     perl
