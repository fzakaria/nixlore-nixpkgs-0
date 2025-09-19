From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbgcode: enable tests
Date: Fri, 19 Sep 2025 12:42:23 +0000
Message-ID: <444332.patch.7939c530eef6@nixpkgs.nixlore.dev>
In-Reply-To: <444332@nixpkgs.nixlore.dev>
References: <444332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444332/commits/7939c530eef6c90caa0054fe584a29d16c7f09af
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbgcode/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libbgcode/package.nix b/pkgs/by-name/li/libbgcode/package.nix
index 5ad44220d625..d6348bc29edd 100644
--- a/pkgs/by-name/li/libbgcode/package.nix
+++ b/pkgs/by-name/li/libbgcode/package.nix
@@ -9,7 +9,7 @@
   boost,
   catch2_3,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libbgcode";
   version = "0-unstable-2025-02-19";
 
@@ -29,9 +29,18 @@ stdenv.mkDerivation {
     heatshrink
     zlib
     boost
+  ];
+
+  checkInputs = [
     catch2_3
   ];
 
+  doCheck = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "LibBGCode_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/prusa3d/libbgcode";
     description = "Prusa Block & Binary G-code reader / writer / converter";
@@ -40,4 +49,4 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ lach ];
     platforms = platforms.unix;
   };
-}
+})
