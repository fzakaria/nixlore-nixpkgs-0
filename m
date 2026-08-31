From: "Austin Butler" <austin@butler.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epkowa: fix iscan-data download
Date: Mon, 31 Aug 2026 01:13:35 +0000
Message-ID: <558210.patch.9e6839b40a4e@nixpkgs.nixlore.dev>
In-Reply-To: <558210@nixpkgs.nixlore.dev>
References: <558210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558210/commits/9e6839b40a4e1775146df0dc92b511eed1fb3d48
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epkowa/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ep/epkowa/package.nix b/pkgs/by-name/ep/epkowa/package.nix
index 8a994baa8cd2..448f90aefbb4 100644
--- a/pkgs/by-name/ep/epkowa/package.nix
+++ b/pkgs/by-name/ep/epkowa/package.nix
@@ -25,23 +25,24 @@ let
     platforms = with lib.platforms; linux;
   };
   plugins' = lib.attrsets.filterAttrs (_: lib.isDerivation) plugins;
-in
-let
   fwdir = symlinkJoin {
     name = "esci-firmware-dir";
     paths = lib.mapAttrsToList (name: value: value + "/share/esci") plugins';
   };
-in
-let
   iscan-data = stdenv.mkDerivation rec {
     pname = "iscan-data";
     version = "1.39.2-1";
 
     src = fetchurl {
       urls = [
-        "http://support.epson.net/linux/src/scanner/iscan/iscan-data_${version}.tar.gz"
+        "https://support.epson.net/linux/src/scanner/iscan/iscan-data_${version}.tar.gz"
         "https://web.archive.org/web/http://support.epson.net/linux/src/scanner/iscan/iscan-data_${version}.tar.gz"
       ];
+      # HTTP 403 otherwise
+      curlOptsList = [
+        "--user-agent"
+        "Mozilla/5.0 Gecko/20100101 Firefox/150.0"
+      ];
       sha256 = "092qhlnjjgz11ifx6mng7mz20i44gc0nlccrbmw18xr5hipbqqka";
     };
 
