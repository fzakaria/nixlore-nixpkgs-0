From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fortune: switch from fetchurl to fetchFromGitHub
Date: Mon, 18 Aug 2025 12:36:48 +0000
Message-ID: <434723.patch.f034373d6501@nixpkgs.nixlore.dev>
In-Reply-To: <434723@nixpkgs.nixlore.dev>
References: <434723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434723/commits/f034373d650185963e0653e13cb51b1f87c522ee
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fortune/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fo/fortune/package.nix b/pkgs/by-name/fo/fortune/package.nix
index 5f784ccd5b47..d84685d72a38 100644
--- a/pkgs/by-name/fo/fortune/package.nix
+++ b/pkgs/by-name/fo/fortune/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   cmake,
   recode,
   perl,
@@ -9,6 +9,7 @@
   fortune,
   libxslt,
   docbook-xsl-nons,
+  shlomif-cmake-modules,
   withOffensive ? false,
 }:
 
@@ -16,13 +17,19 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fortune-mod";
   version = "3.26.0";
 
-  # We use fetchurl instead of fetchFromGitHub because the release pack has some
-  # special files.
-  src = fetchurl {
-    url = "https://github.com/shlomif/fortune-mod/releases/download/fortune-mod-${finalAttrs.version}/fortune-mod-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-rE0UhsrJuZkEkQcTa5QQb+mKSurADsY1sUTEN2S//kw=";
+  src = fetchFromGitHub {
+    owner = "shlomif";
+    repo = "fortune-mod";
+    tag = "fortune-mod-${finalAttrs.version}";
+    hash = "sha256-9Tbje6nfIk6SJBVngpurbsr/5PjjriqFYkQqVggWj3Y=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/fortune-mod";
+
+  postPatch = ''
+    ln -s ${shlomif-cmake-modules}/lib/cmake/Shlomif_Common.cmake ./cmake/Shlomif_Common.cmake
+  '';
+
   nativeBuildInputs = [
     cmake
     (perl.withPackages (p: [
