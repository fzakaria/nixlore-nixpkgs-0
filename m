From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xviewer: 3.4.16 -> 3.4.17
Date: Sat, 26 Sep 2026 02:28:11 +0000
Message-ID: <567037.patch.472e9e61c4e0@nixpkgs.nixlore.dev>
In-Reply-To: <567037@nixpkgs.nixlore.dev>
References: <567037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567037/commits/472e9e61c4e0a1d402f07ec0cd7f811e55167db4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xviewer/compare/3.4.16...3.4.17
---
 pkgs/by-name/xv/xviewer/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/xv/xviewer/package.nix b/pkgs/by-name/xv/xviewer/package.nix
index 1d1309d7792b..f69e97fd2092 100644
--- a/pkgs/by-name/xv/xviewer/package.nix
+++ b/pkgs/by-name/xv/xviewer/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   docbook_xsl,
   exempi,
   gdk-pixbuf,
@@ -35,23 +34,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xviewer";
-  version = "3.4.16";
+  version = "3.4.17";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xviewer";
     rev = finalAttrs.version;
-    hash = "sha256-ayd91gVLuSUVlCxaPSBbx7hg4tthVTaBEnl5V9YYbQw=";
+    hash = "sha256-U6p79pgiXdCLLnLZ4h3fvXj9UXG0atBccoBXGvAM5Yo=";
   };
 
-  patches = [
-    # build: Add support for GIRepository-2.0.
-    (fetchpatch {
-      url = "https://github.com/linuxmint/xviewer/commit/74d7d4ba2584c658ae6fb87208543671664943cc.patch";
-      hash = "sha256-lL4MTvC2RvdVZ4O5RaYyK+1sHnLGPYzGNbZ99aN22U8=";
-    })
-  ];
-
   nativeBuildInputs = [
     docbook_xsl
     gobject-introspection
