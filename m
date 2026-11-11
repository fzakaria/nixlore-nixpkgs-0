From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lz4: 1.10.0 -> 1.11.1
Date: Wed, 11 Nov 2026 23:07:12 +0000
Message-ID: <586959.patch.b0b1cf7958c6@nixpkgs.nixlore.dev>
In-Reply-To: <586959@nixpkgs.nixlore.dev>
References: <586959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586959/commits/b0b1cf7958c6090b929fd4dd4d5aa30793bb279e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/lz4/lz4/releases/tag/v1.11.1
---
 pkgs/by-name/lz/lz4/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/lz/lz4/package.nix b/pkgs/by-name/lz/lz4/package.nix
index 39b19d2b9ea5..2867c023364f 100644
--- a/pkgs/by-name/lz/lz4/package.nix
+++ b/pkgs/by-name/lz/lz4/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   valgrind,
   testers,
@@ -10,23 +9,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lz4";
-  version = "1.10.0";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     repo = "lz4";
     owner = "lz4";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/dG1n59SKBaEBg72pAWltAtVmJ2cXxlFFhP+klrkTos=";
+    hash = "sha256-ZuizCK3zcF4BEn5g9s0XhHOUvzgEFA4h66BM+bfUDSA=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2025-62813.patch";
-      url = "https://github.com/lz4/lz4/commit/f64efec011c058bd70348576438abac222fe6c82.patch";
-      hash = "sha256-qOvK0A3MGX14WdhThV7m4G6s+ZMP6eA/07A2BY5nesY=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
   ];
