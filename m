From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] unicode-character-database: adopt & modernize
Date: Fri, 13 Nov 2026 12:35:19 +0000
Message-ID: <587654.patch.23882f025808@nixpkgs.nixlore.dev>
In-Reply-To: <587654@nixpkgs.nixlore.dev>
References: <587654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587654/commits/23882f025808d9134f468bd4e77142bf53afd535
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../un/unicode-character-database/package.nix       | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unicode-character-database/package.nix b/pkgs/by-name/un/unicode-character-database/package.nix
index c44ad3ab04de..37bf8cac9c81 100644
--- a/pkgs/by-name/un/unicode-character-database/package.nix
+++ b/pkgs/by-name/un/unicode-character-database/package.nix
@@ -5,14 +5,18 @@
   unzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "unicode-character-database";
   version = "17.0.0";
 
   src = fetchurl {
-    url = "https://www.unicode.org/Public/${version}/ucd/UCD.zip";
+    url = "https://www.unicode.org/Public/${finalAttrs.version}/ucd/UCD.zip";
     sha256 = "sha256-IGbRkJsuqTkWzgktocDuSAjqPvhAfJS08U9bfrJj0o4=";
   };
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = false; # nothing to build
+  doCheck = false; # no tests to run
 
   nativeBuildInputs = [
     unzip
@@ -35,5 +39,8 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://www.unicode.org/";
     license = lib.licenses.unicode-30;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      sandarukasa
+    ];
   };
-}
+})
