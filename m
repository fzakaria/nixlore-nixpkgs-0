From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucash: 5.16 -> 5.17, modernize
Date: Mon, 28 Sep 2026 20:50:43 +0000
Message-ID: <568016.patch.fa6445ce4d85@nixpkgs.nixlore.dev>
In-Reply-To: <568016@nixpkgs.nixlore.dev>
References: <568016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568016/commits/fa6445ce4d852dbcc814fb5b2d12931134a8c03b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Gnucash/gnucash/releases/tag/5.17
Diff: https://github.com/Gnucash/gnucash/compare/5.16...5.17
---
 pkgs/by-name/gn/gnucash/0003-remove-valgrind.patch |  5 +++--
 pkgs/by-name/gn/gnucash/package.nix                | 10 +++++-----
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gn/gnucash/0003-remove-valgrind.patch b/pkgs/by-name/gn/gnucash/0003-remove-valgrind.patch
index 329b87985383..04158398d156 100644
--- a/pkgs/by-name/gn/gnucash/0003-remove-valgrind.patch
+++ b/pkgs/by-name/gn/gnucash/0003-remove-valgrind.patch
@@ -27,8 +27,9 @@ index 95ff42cd8f..1c1944a811 100644
  
  set_local_dist(gnucash_DIST_local CMakeLists.txt environment.in generate-gnc-script
      gnucash.cpp gnucash-commands.cpp gnucash-cli.cpp gnucash-core-app.cpp
--    gnucash-locale-macos.mm gnucash-locale-windows.c gnucash.rc.in gnucash-valgrind.in
-+    gnucash-locale-macos.mm gnucash-locale-windows.c gnucash.rc.in
+     gnucash-locale-macos.mm gnucash-locale-windows.c gnucash.rc.in
+-    gnucash-valgrind.in gnucash-manifest.rc gnucash-utf8.manifest
++    gnucash-manifest.rc gnucash-utf8.manifest
      ${gnucash_GRESOURCES}
      ${gnucash_noinst_HEADERS} ${gnucash_EXTRA_DIST})
  
diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index 6c5f3669e0dd..69f15c28097f 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -37,12 +37,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnucash";
-  version = "5.16";
+  version = "5.17";
 
   # raw source code doesn't work out of box; fetchFromGitHub not usable
   src = fetchurl {
     url = "https://github.com/Gnucash/gnucash/releases/download/${finalAttrs.version}/gnucash-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-u5tsZ+u2o+Btn/T04EF6l77wFZ0mkSvpsOdaMpAf1JM=";
+    hash = "sha256-PRioj1uCMPAeBMLS1zv5Xn3NO/jYzub/pUuyTe5YuF8=";
   };
 
   nativeBuildInputs = [
@@ -55,8 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DWITH_PYTHON=\"ON\""
-    "-DPYTHON_SYSCONFIG_BUILD=\"$out\""
+    (lib.cmakeBool "WITH_PYTHON" true)
+    (lib.cmakeFeature "PYTHON_SYSCONFIG_BUILD" "$out")
   ];
 
   env = {
@@ -134,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
         owner = "Gnucash";
         repo = "gnucash-docs";
         tag = finalAttrs.version;
-        hash = "sha256-KC2POdwKma2CWpom3kN4X4MAItJFeWHl4SIV7sb+KCo=";
+        hash = "sha256-vCuulyhAk64QYdD3ceCESFNTpHm4Y4K6RxB9fh6ZXf0=";
       };
 
       nativeBuildInputs = [ cmake ];
