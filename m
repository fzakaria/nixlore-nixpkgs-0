From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] man-db: use finalAttrs
Date: Sun, 11 Jan 2026 20:06:46 +0000
Message-ID: <479130.patch.0cccdb8ae894@nixpkgs.nixlore.dev>
In-Reply-To: <479130@nixpkgs.nixlore.dev>
References: <479130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479130/commits/0cccdb8ae894fc3928a2c6936bcb655a424d586a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-db/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index 452168467836..0e0f9e71aabb 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -20,12 +20,12 @@ let
   libiconv' =
     if stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD then libiconvReal else libiconv;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "man-db";
   version = "2.13.1";
 
   src = fetchurl {
-    url = "mirror://savannah/man-db/man-db-${version}.tar.xz";
+    url = "mirror://savannah/man-db/man-db-${finalAttrs.version}.tar.xz";
     hash = "sha256-iv67b362u4VCkpRYhB9cfm8kDjDIY1jB+8776gdsh9k=";
   };
 
@@ -129,4 +129,4 @@ stdenv.mkDerivation rec {
     mainProgram = "man";
     maintainers = with lib.maintainers; [ mdaniels5757 ];
   };
-}
+})
