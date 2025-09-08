From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinycdb: 0.80 -> 0.81
Date: Mon, 08 Sep 2025 11:47:53 +0000
Message-ID: <441186.patch.a1623ab7516c@nixpkgs.nixlore.dev>
In-Reply-To: <441186@nixpkgs.nixlore.dev>
References: <441186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441186/commits/a1623ab7516cc90d97b1509ebbf0397244b26d30
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinycdb/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ti/tinycdb/package.nix b/pkgs/by-name/ti/tinycdb/package.nix
index 3612958ea36d..415960152764 100644
--- a/pkgs/by-name/ti/tinycdb/package.nix
+++ b/pkgs/by-name/ti/tinycdb/package.nix
@@ -12,12 +12,12 @@ let
   ar = if !isCross then "ar" else "${cross}-ar";
   ranlib = if !isCross then "ranlib" else "${cross}-ranlib";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     sed -i 's,set --, set -x; set --,' Makefile
   '';
   pname = "tinycdb";
-  version = "0.80";
+  version = "0.81";
   # In general, static library (.a) goes to "dev", shared (.so) to
   # "lib". In case of static build, there is no .so library, so "lib"
   # output is useless and empty.
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mkdir -p $dev/lib $out/bin
     mv $out/lib/libcdb.a $dev/lib
-    rmdir $out/lib
+    rm --recursive $out/lib
   ''
   + (
     if static then
@@ -55,8 +55,8 @@ stdenv.mkDerivation rec {
   );
 
   src = fetchurl {
-    url = "http://www.corpit.ru/mjt/tinycdb/${pname}-${version}.tar.gz";
-    sha256 = "sha256-wyG5BekCwsqZo/+Kjd39iCMkf+Ht7IpLuF+Dhpxjn7g=";
+    url = "https://www.corpit.ru/mjt/tinycdb/tinycdb-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Rp3i1EW/VIgPZS9LbclcfN9vVQLDVSSkWyEi1w1H68I=";
   };
 
   meta = with lib; {
@@ -74,4 +74,4 @@ stdenv.mkDerivation rec {
     license = licenses.publicDomain;
     platforms = platforms.linux;
   };
-}
+})
