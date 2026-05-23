From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xbase: unbreak
Date: Sat, 23 May 2026 14:42:35 +0000
Message-ID: <523385.patch.4a1111f841b5@nixpkgs.nixlore.dev>
In-Reply-To: <523385@nixpkgs.nixlore.dev>
References: <523385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523385/commits/4a1111f841b5c9cd4ce3d41e67cfd45c03b9de69
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbase/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xb/xbase/package.nix b/pkgs/by-name/xb/xbase/package.nix
index 9ef560c9e929..e3f9225af75b 100644
--- a/pkgs/by-name/xb/xbase/package.nix
+++ b/pkgs/by-name/xb/xbase/package.nix
@@ -4,12 +4,12 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xbase";
   version = "3.1.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/xdb/xbase64-${version}.tar.gz";
+    url = "mirror://sourceforge/xdb/xbase64-${finalAttrs.version}.tar.gz";
     sha256 = "17287kz1nmmm64y7zp9nhhl7slzlba09h6cc83w4mvsqwd9w882r";
   };
 
@@ -30,11 +30,14 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+    sed -i '1i#include <cstdarg>' xbase64/xbstring.cpp
+  '';
+
   meta = {
     homepage = "https://sourceforge.net/projects/xdb/";
     description = "C++ class library formerly known as XDB";
     platforms = lib.platforms.linux;
-    broken = true; # Fails to build against gcc-14, no upstream activity.
     license = lib.licenses.lgpl2;
   };
-}
+})
