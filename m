From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netcat-openbsd: 1.234-2 -> 1.238-1
Date: Mon, 27 Jul 2026 22:56:06 +0000
Message-ID: <546469.patch.74ed43b24ea9@nixpkgs.nixlore.dev>
In-Reply-To: <546469@nixpkgs.nixlore.dev>
References: <546469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546469/commits/74ed43b24ea9f946bebead55aa9bc88fdd81e2be
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://salsa.debian.org/debian/netcat-openbsd/-/compare/debian/1.234-2...debian/1.238-1
---
 pkgs/by-name/ne/netcat-openbsd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netcat-openbsd/package.nix b/pkgs/by-name/ne/netcat-openbsd/package.nix
index d16a6a23aa3a..260fa65d49d6 100644
--- a/pkgs/by-name/ne/netcat-openbsd/package.nix
+++ b/pkgs/by-name/ne/netcat-openbsd/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netcat-openbsd";
-  version = "1.234-2";
+  version = "1.238-1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "debian";
     repo = "netcat-openbsd";
     tag = "debian/${finalAttrs.version}";
-    hash = "sha256-kA9QzEI4nutQrKonHw+SxWYbuBLtn91edMAk8JBdAhU=";
+    hash = "sha256-CCxPZmZlTRNcQ985zf1RVYE4m3OHTM8FFWol1g8Osjc=";
   };
 
   postPatch = ''
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs debian/tests/client-server debian/checks/netcat
 
     # normally built by debian/rules
-    $CC -shared -o debian/checks/readpassphrase.so debian/checks/readpassphrase.c
+    $CC -shared -o debian/checks/readpassphrase${stdenv.hostPlatform.extensions.sharedLibrary} debian/checks/readpassphrase.c
     $CC -o debian/checks/sun_path-size debian/checks/sun_path-size.c
 
     # name resolution does not really exists in sandbox
