From: "jasonxue" <jason@xuechunxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mupdf: 1.26.8 -> 1.26.10
Date: Thu, 23 Oct 2025 13:29:34 +0000
Message-ID: <454898.patch.59728f1432e4@nixpkgs.nixlore.dev>
In-Reply-To: <454898@nixpkgs.nixlore.dev>
References: <454898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454898/commits/59728f1432e4290e092defc1f58aff72315d0342
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mupdf/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 1d3b8cea5f99..b370ef2acef1 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -38,17 +38,13 @@
   xcbuild,
   gitUpdater,
   enableBarcode ? false,
-
   # for passthru.tests
   cups-filters,
   zathura,
   mupdf,
 }:
-
 assert enablePython -> enableCxx;
-
 let
-
   freeglut-mupdf = freeglut.overrideAttrs (old: rec {
     pname = "freeglut-mupdf";
     version = "3.0.0-r${src.rev}";
@@ -67,16 +63,14 @@ let
         --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.8.8 FATAL_ERROR)" "CMAKE_MINIMUM_REQUIRED(VERSION 3.10 FATAL_ERROR)"
     '';
   });
-
 in
-
 stdenv.mkDerivation rec {
-  version = "1.26.8";
+  version = "1.26.10";
   pname = "mupdf";
 
   src = fetchurl {
     url = "https://mupdf.com/downloads/archive/${pname}-${version}-source.tar.gz";
-    hash = "sha256-6NJIpmbSOG9KIBTWgLbojeXOn9jIR7DidMvswSTzPMc=";
+    hash = "sha256-FlPzW9j72XDwVSPv3H+G5B6XKOJWSjKVKW4Dz1mlFDc=";
   };
 
   patches = [
