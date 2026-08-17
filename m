From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libconfuse: 3.3 -> 3.4
Date: Mon, 17 Aug 2026 21:32:40 +0000
Message-ID: <553723.patch.150607f5735c@nixpkgs.nixlore.dev>
In-Reply-To: <553723@nixpkgs.nixlore.dev>
References: <553723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553723/commits/150607f5735cf0641bb289efd1e34bce6d6b8f33
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libconfuse/package.nix | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/li/libconfuse/package.nix b/pkgs/by-name/li/libconfuse/package.nix
index d9fce644cda0..3466b7a16433 100644
--- a/pkgs/by-name/li/libconfuse/package.nix
+++ b/pkgs/by-name/li/libconfuse/package.nix
@@ -2,34 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   flex,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libconfuse";
-  version = "3.3";
+  version = "3.4";
 
   src = fetchFromGitHub {
-    sha256 = "1npfk5jv59kk4n8pkyx89fn9s6p8x3gbffs42jaw24frgxfgp8ca";
-    rev = "v${finalAttrs.version}";
-    repo = "libconfuse";
     owner = "libconfuse";
+    repo = "libconfuse";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-sC8O6vcMKvRdRCTXpKl6lgmzFUVG8/LBE7XsGX8F9e4=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2022-40320.patch";
-      urls = [
-        "https://sources.debian.org/data/main/libc/libconfuse/3.3-3/debian/patches/CVE-2022-40320.patch"
-        # files on sources.debian.org can disappear
-        "https://web.archive.org/web/20230107133212/https://sources.debian.org/data/main/libc/libconfuse/3.3-3/debian/patches/CVE-2022-40320.patch"
-      ];
-      sha256 = "sha256-ftfE9JFz4nyRSOb2xHb9BAtgWn5Yv2WLm4RegDLtiBw=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace tests/Makefile.am \
       --replace 'TESTS            += empty_string' "" \
