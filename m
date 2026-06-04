From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amrwb: migrate to finalAttrs, fix broken url
Date: Thu, 04 Jun 2026 16:15:04 +0000
Message-ID: <528020.patch.632ad21a6754@nixpkgs.nixlore.dev>
In-Reply-To: <528020@nixpkgs.nixlore.dev>
References: <528020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528020/commits/632ad21a6754e8d7901e2146f904959ec2011d4f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/am/amrwb/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/am/amrwb/package.nix b/pkgs/by-name/am/amrwb/package.nix
index 9361a10d0431..e2f28927c88f 100644
--- a/pkgs/by-name/am/amrwb/package.nix
+++ b/pkgs/by-name/am/amrwb/package.nix
@@ -5,18 +5,21 @@
   unzip,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "amrwb";
   version = "11.0.0.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   srcAmr = fetchurl {
     url = "http://www.3gpp.org/ftp/Specs/archive/26_series/26.204/26204-b00.zip";
-    sha256 = "1v4zhs6f1mf1xkrzhljh05890in0rpr5d5pcak9h4igxhd2c91f8";
+    hash = "sha256-yIXERIP9RQLTVOyWVvLNwEaQUAFQUvjz7MHV4IyGn+w=";
   };
 
   src = fetchurl {
-    url = "http://www.penguin.cz/~utx/ftp/amr/amrwb-${version}.tar.bz2";
-    sha256 = "1p6m9nd08mv525w14py9qzs9zwsa5i3vxf5bgcmcvc408jqmkbsw";
+    url = "https://slackware.uk/sbosrcarch/by-name/audio/amrwb/amrwb-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-XK9ZsUSAsM0qe6u4vkcsSvOf9MfJXxJ4EWVXBJpN1dw=";
   };
 
   nativeBuildInputs = [ unzip ];
@@ -38,4 +41,4 @@ stdenv.mkDerivation rec {
     # some countries, not redistributable.
     license = lib.licenses.unfree;
   };
-}
+})
