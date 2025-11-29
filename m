From: "conatsera" <austin_conatser@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36 and fetch patches from salsa
Date: Sat, 29 Nov 2025 20:53:28 +0000
Message-ID: <466371.patch.ce32e161b8af@nixpkgs.nixlore.dev>
In-Reply-To: <466371@nixpkgs.nixlore.dev>
References: <466371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466371/commits/ce32e161b8af672f57a59c41ec1a008303650f56
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1df3a50dbbb658821d411033e67ea5ad8f06d342)
---
 pkgs/by-name/tc/tcp_wrappers/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tc/tcp_wrappers/package.nix b/pkgs/by-name/tc/tcp_wrappers/package.nix
index e9319aaa4974..b94ed2135e7b 100644
--- a/pkgs/by-name/tc/tcp_wrappers/package.nix
+++ b/pkgs/by-name/tc/tcp_wrappers/package.nix
@@ -1,5 +1,6 @@
 {
   fetchurl,
+  fetchFromGitLab,
   lib,
   stdenv,
   libnsl,
@@ -7,28 +8,31 @@
 
 let
   vanillaVersion = "7.6.q";
-  patchLevel = "33";
+  patchLevel = "36";
 in
 stdenv.mkDerivation rec {
   pname = "tcp-wrappers";
   version = "${vanillaVersion}-${patchLevel}";
 
   src = fetchurl {
-    url = "mirror://debian/pool/main/t/tcp-wrappers/tcp-wrappers_${vanillaVersion}.orig.tar.gz";
-    sha256 = "0p9ilj4v96q32klavx0phw9va21fjp8vpk11nbh6v2ppxnnxfhwm";
+    url = "http://ftp.porcupine.org/pub/security/tcp_wrappers_7.6.tar.gz";
+    hash = "sha256-lUPXre33im3gsiHMu9GVLgi1E4cX9K3oFAObtImkMV0=";
   };
 
-  debian = fetchurl {
-    url = "mirror://debian/pool/main/t/tcp-wrappers/tcp-wrappers_${version}.debian.tar.xz";
-    hash = "sha256-Lykjyu4hKDS/DqQ8JAFhKDffHrbJ9W1gjBKNpdaNRew=";
+  debian = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "md";
+    repo = "tcp-wrappers";
+    tag = "debian/${version}";
+    hash = "sha256-SPJmhtgysChnxlta5l1huRq66YcEmHvx1Xs4k7iznTg=";
   };
 
   prePatch = ''
-    tar -xaf $debian
+    cp -r $debian/debian .
     patches="$(cat debian/patches/series | sed 's,^,debian/patches/,') $patches"
 
-    substituteInPlace Makefile --replace STRINGS STRINGDEFS
-    substituteInPlace debian/patches/13_shlib_weaksym --replace STRINGS STRINGDEFS
+    substituteInPlace Makefile --replace-fail STRINGS STRINGDEFS
+    substituteInPlace debian/patches/13_shlib_weaksym --replace-fail STRINGS STRINGDEFS
   '';
 
   # Fix __BEGIN_DECLS usage (even if it wasn't non-standard, this doesn't include sys/cdefs.h)
