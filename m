From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kore: 4.2.3 -> 4.3.0 (#583081)
Date: Fri, 04 Dec 2026 13:07:28 +0000
Message-ID: <597494.patch.bb85d2efe2dd@nixpkgs.nixlore.dev>
In-Reply-To: <597494@nixpkgs.nixlore.dev>
References: <597494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597494/commits/bb85d2efe2ddca12f886ec3a7d8841f3a1a5477d
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ko/kore/package.nix | 28 +++++-----------------------
 1 file changed, 5 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ko/kore/package.nix b/pkgs/by-name/ko/kore/package.nix
index b04a8ffa16cf..b048dfbcefbb 100644
--- a/pkgs/by-name/ko/kore/package.nix
+++ b/pkgs/by-name/ko/kore/package.nix
@@ -1,8 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  fetchpatch,
+  fetchurl,
   openssl,
   curl,
   libpq,
@@ -11,26 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kore";
-  version = "4.2.3";
+  version = "4.3.0";
 
-  src = fetchFromGitHub {
-    owner = "jorisvink";
-    repo = "kore";
-    rev = finalAttrs.version;
-    sha256 = "sha256-p0M2P02xwww5EnT28VnEtj5b+/jkPW3YkJMuK79vp4k=";
+  src = fetchurl {
+    url = "https://kore.io/releases/kore-${finalAttrs.version}.tar.gz";
+    hash = "sha256-lPdn6xE/LJehM7lgnHjE43lcQg3IcmFU7c5Jll32uO0=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/jorisvink/kore/commit/978cb0ab79c9c939c35996f34f7d835f9c671831.patch";
-      hash = "sha256-uHTWiliM4m2i9/6GQQfnAo31XBXd/2+fzysPeNo2dQ0=";
-    })
-    (fetchpatch {
-      url = "https://github.com/jorisvink/kore/commit/6122affe22bf676eed0f544e421c53699aa7a2e2.patch";
-      hash = "sha256-xaiUOjBJPEgEwwuseXe6VbOTkOCKdQ5tuwDdL7DojHM=";
-    })
-  ];
-
   buildInputs = [
     openssl
     curl
@@ -52,10 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     "DEBUG=1"
   ];
 
-  preBuild = ''
-    make platform.h
-  '';
-
   env.NIX_CFLAGS_COMPILE = toString (
     [
       "-Wno-error=deprecated-declarations"
