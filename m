From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libyuv: enable strictDeps, move gtest to checkInputs
Date: Fri, 06 Nov 2026 17:01:46 +0000
Message-ID: <584088.patch.180f6001c17c@nixpkgs.nixlore.dev>
In-Reply-To: <584088@nixpkgs.nixlore.dev>
References: <584088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584088/commits/180f6001c17c2a38e7408e4c3bb7f88a155a9826
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But now we should only build the tests if we have gtest,
i.e. if we have doCheck.
---
 pkgs/by-name/li/libyuv/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libyuv/package.nix b/pkgs/by-name/li/libyuv/package.nix
index f8de345929ea..f6336c7eec94 100644
--- a/pkgs/by-name/li/libyuv/package.nix
+++ b/pkgs/by-name/li/libyuv/package.nix
@@ -7,7 +7,7 @@
   gtest,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libyuv";
   version = "1908"; # Defined in: include/libyuv/version.h
 
@@ -27,14 +27,19 @@ stdenv.mkDerivation {
   ];
 
   cmakeFlags = [
-    "-DUNIT_TEST=ON"
+    (lib.cmakeBool "UNIT_TEST" finalAttrs.finalPackage.doCheck)
   ];
 
   buildInputs = [
     libjpeg
+  ];
+
+  checkInputs = [
     gtest
   ];
 
+  strictDeps = true;
+
   postPatch = ''
     mkdir -p $out/lib/pkgconfig
     cp ${./yuv.pc} $out/lib/pkgconfig/libyuv.pc
@@ -65,4 +70,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ leixb ];
     license = lib.licenses.bsd3;
   };
-}
+})
