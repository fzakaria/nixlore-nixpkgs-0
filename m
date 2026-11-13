From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] unihan-database: adopt & modernize
Date: Fri, 13 Nov 2026 12:35:18 +0000
Message-ID: <587654.patch.9fa3b419a527@nixpkgs.nixlore.dev>
In-Reply-To: <587654@nixpkgs.nixlore.dev>
References: <587654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587654/commits/9fa3b419a5277db989bc6fa9350d5e7179fb0acc
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unihan-database/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unihan-database/package.nix b/pkgs/by-name/un/unihan-database/package.nix
index b58bcdd9ce10..2f66e868bc5b 100644
--- a/pkgs/by-name/un/unihan-database/package.nix
+++ b/pkgs/by-name/un/unihan-database/package.nix
@@ -1,14 +1,19 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   unzip,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "unihan-database";
   version = "18.0.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = false; # nothing to build
+  doCheck = false; # no tests to run
+
   src = fetchurl {
     url = "https://www.unicode.org/Public/${finalAttrs.version}/ucd/Unihan.zip";
     hash = "sha256-TJPqnB9jZFFymoQJePFmelOIavN7qFT9zOEJchxj1D4=";
@@ -40,5 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.unicode.org/";
     license = lib.licenses.unicode-30;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      sandarukasa
+    ];
   };
 })
