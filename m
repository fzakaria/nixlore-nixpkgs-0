From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] geoserver: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:38:45 +0000
Message-ID: <600706.patch.f207c4c500fa@nixpkgs.nixlore.dev>
In-Reply-To: <600706@nixpkgs.nixlore.dev>
References: <600706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600706/commits/f207c4c500fad8171c8e70338dc9a37912bf9924
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geoserver/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/geoserver/package.nix b/pkgs/by-name/ge/geoserver/package.nix
index 2adf1c50d4fd..17b6cc0dbd26 100644
--- a/pkgs/by-name/ge/geoserver/package.nix
+++ b/pkgs/by-name/ge/geoserver/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bashNonInteractive,
   callPackage,
   fetchurl,
   makeWrapper,
@@ -17,18 +18,26 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZlINnevvt2iblsi5sTNDDw69so50zliyNV2He46aAbw=";
   };
 
-  sourceRoot = ".";
+  # Unpack into a directory so that installPhase does not copy .attrs.json and .attrs.sh
+  unpackCmd = "unzip -d geoserver $curSrc";
 
   patches = [
     # set GEOSERVER_DATA_DIR to current working directory if not provided
     ./data-dir.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     unzip
     makeWrapper
   ];
 
+  # Shebangs of startup.sh and shutdown.sh.  Bash is not in buildInputs
+  # because the wrappers add buildInputs to PATH and to the library path.
+  depsHostHost = [ bashNonInteractive ];
+
   installPhase =
     let
       inputs = finalAttrs.buildInputs or [ ];
