From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cfitsio: add passthru.updateScript
Date: Fri, 05 Sep 2025 15:20:48 +0000
Message-ID: <440450.patch.6acdc0bca7e3@nixpkgs.nixlore.dev>
In-Reply-To: <440450@nixpkgs.nixlore.dev>
References: <440450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440450/commits/6acdc0bca7e34e13f24adf14c6c81028505406c1
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfitsio/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cf/cfitsio/package.nix b/pkgs/by-name/cf/cfitsio/package.nix
index c9fc22644613..9e8ff8e1fda4 100644
--- a/pkgs/by-name/cf/cfitsio/package.nix
+++ b/pkgs/by-name/cf/cfitsio/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  gitUpdater,
   cmake,
   bzip2,
   curl,
@@ -73,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
     rm "$bin/bin/smem" "$bin/bin/speed"
   '';
 
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "${finalAttrs.pname}-"; };
+  };
+
   meta = {
     homepage = "https://heasarc.gsfc.nasa.gov/fitsio/";
     description = "Library for reading and writing FITS data files";
