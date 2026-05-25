From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcape: unstable-2018-03-01 -> 1.2
Date: Mon, 25 May 2026 12:19:13 +0000
Message-ID: <523983.patch.e56d772fd0a1@nixpkgs.nixlore.dev>
In-Reply-To: <523983@nixpkgs.nixlore.dev>
References: <523983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523983/commits/e56d772fd0a1a7a2807e15fbf4efc67a285b2ea6
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream repo owner deleted the GitHub account, switch to the version maintained in Debian
---
 pkgs/by-name/xc/xcape/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xc/xcape/package.nix b/pkgs/by-name/xc/xcape/package.nix
index b13d3d4e7779..20ecf58592bd 100644
--- a/pkgs/by-name/xc/xcape/package.nix
+++ b/pkgs/by-name/xc/xcape/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchurl,
+  fetchpatch,
   pkg-config,
   libx11,
   libxtst,
@@ -11,15 +12,20 @@
 
 stdenv.mkDerivation {
   pname = "xcape";
-  version = "unstable-2018-03-01";
+  version = "1.2";
 
-  src = fetchFromGitHub {
-    owner = "alols";
-    repo = "xcape";
-    rev = "a34d6bae27bbd55506852f5ed3c27045a3c0bd9e";
-    sha256 = "04grs4w9kpfzz25mqw82zdiy51g0w355gpn5b170p7ha5972ykc8";
+  src = fetchurl {
+    url = "http://deb.debian.org/debian/pool/main/x/xcape/xcape_1.2.orig.tar.gz";
+    hash = "sha256-on7YhP2U8DBYr2Wjnt/jrz8vj7t2upkgACp2vgf7KCE=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/x/xcape/1.2-3/debian/patches/0001-Fix-cross-building-by-removing-hard-coded-pkg-config.patch";
+      hash = "sha256-uQNy7EIQdAO5iHYNA2pBoDltNrn1xrfAAjN/ZdGGa4s=";
+    })
+  ];
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
