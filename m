From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ta-lib: 0.4.0 -> 0.6.4
Date: Sat, 20 Jun 2026 19:36:35 +0000
Message-ID: <533696.patch.74800933bf54@nixpkgs.nixlore.dev>
In-Reply-To: <533696@nixpkgs.nixlore.dev>
References: <533696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533696/commits/74800933bf54a87907faa6d6b7c0f6deabb9698b
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lib remains version `0.4.0` since 2007: https://web.archive.org/web/20230602201010/https://ta-lib.org/hdr_dw.html
until `2024-12` they released `0.6.1`: https://github.com/TA-Lib/ta-lib/releases/tag/v0.6.1

The original src is a GitHub repo that created by the maintainer who initialized this pkg in #206363
it contains files from the uncompressed release tarball on https://sourceforge.net/projects/ta-lib/files/ta-lib/0.4.0/ta-lib-0.4.0-src.tar.gz/download
which differs from source in SVN repo on sourceforge: https://sourceforge.net/p/ta-lib/code/HEAD/tree/tags/release-0-4-0/ta-lib/c/
and later its official GitHub repo: https://github.com/TA-Lib/ta-lib/tree/v0.4.0
---
 pkgs/by-name/ta/ta-lib/package.nix | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ta/ta-lib/package.nix b/pkgs/by-name/ta/ta-lib/package.nix
index 31cfee9f0d43..c689c554288b 100644
--- a/pkgs/by-name/ta/ta-lib/package.nix
+++ b/pkgs/by-name/ta/ta-lib/package.nix
@@ -3,31 +3,23 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ta-lib";
-  version = "0.4.0";
+  version = "0.6.4";
   src = fetchFromGitHub {
-    owner = "rafa-dot-el";
-    repo = "talib";
-    rev = finalAttrs.version;
-    sha256 = "sha256-bIzN8f9ZiOLaVzGAXcZUHUh/v9z1U+zY+MnyjJr1lSw=";
+    owner = "TA-Lib";
+    repo = "ta-lib";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aTRiScPNWsGDwJvumZXlMilvSDYZVDWgpeZ2F/S5WgQ=";
   };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-  hardeningDisable = [ "format" ];
-
+  nativeBuildInputs = [ autoreconfHook ];
   meta = {
     description = "Add technical analysis to your own financial market trading applications";
     mainProgram = "ta-lib-config";
     homepage = "https://ta-lib.org/";
     license = lib.licenses.bsd3;
-
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ rafael ];
   };
