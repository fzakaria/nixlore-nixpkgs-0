From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aprutil: 1.6.3 -> 1.6.5
Date: Sun, 30 Aug 2026 19:45:41 +0000
Message-ID: <558148.patch.da43d186b330@nixpkgs.nixlore.dev>
In-Reply-To: <558148@nixpkgs.nixlore.dev>
References: <558148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558148/commits/da43d186b33013f433d0ca4696a81761f9a65655
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://downloads.apache.org/apr/CHANGES-APR-UTIL-1.6

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit a391d005112dd690513a2039229ceed527f96775)
---
 pkgs/by-name/ap/aprutil/package.nix | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ap/aprutil/package.nix b/pkgs/by-name/ap/aprutil/package.nix
index 1426ed26556f..176737717b5f 100644
--- a/pkgs/by-name/ap/aprutil/package.nix
+++ b/pkgs/by-name/ap/aprutil/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   makeWrapper,
   apr,
   expat,
@@ -25,26 +24,15 @@ assert ldapSupport -> openldap != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apr-util";
-  version = "1.6.3";
+  version = "1.6.5";
 
   src = fetchurl {
     url = "mirror://apache/apr/apr-util-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-pBB243EHRjJsOUUEKZStmk/KwM4Cd92P6gdv7DyXcrU=";
+    sha256 = "sha256-lt4d1vagR20tLnlkkm2MHdw7sOIQ4bGBLTulpFSjkuI=";
   };
 
   patches = [
     ./fix-libxcrypt-build.patch
-    # Fix incorrect Berkeley DB detection with newer versions of clang due to implicit `int` on main errors.
-    (fetchpatch {
-      url = "https://github.com/apache/apr-util/commit/2d838ff7319bd384a0b177f40ac19c4b6c81436d.patch?full_index=1";
-      hash = "sha256-/N6V5D1d9R6AVjHUwy3Ne839D3ZSsF3Hpn8W9sx1sXM=";
-      excludes = [ "CHANGES" ];
-    })
-    # Fix error with missing function prototype
-    (fetchpatch {
-      url = "https://github.com/apache/apr-util/commit/e67caa006c75181b45b761cd50294cb3c8e18f1a.patch?full_index=1";
-      hash = "sha256-fwKT7mGPHIgJ5uG/KAOOE/38FSNfow+GJgHCxcp9mgI=";
-    })
   ]
   ++ lib.optional stdenv.hostPlatform.isFreeBSD ./include-static-dependencies.patch;
 
