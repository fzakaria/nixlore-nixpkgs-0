From: "Joey Ekstrom" <joey@ekstech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tsduck: updated build dependencies to use optimized zlib for editline
Date: Fri, 08 Aug 2025 22:32:30 +0000
Message-ID: <432115.patch.8409f57a18bc@nixpkgs.nixlore.dev>
In-Reply-To: <432115@nixpkgs.nixlore.dev>
References: <432115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432115/commits/8409f57a18bc250a8db1395c37db9275ab8ee065
X-GitHub-Login: jcekstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsduck/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ts/tsduck/package.nix b/pkgs/by-name/ts/tsduck/package.nix
index 4d0e5850648b..88fa3a227e7c 100644
--- a/pkgs/by-name/ts/tsduck/package.nix
+++ b/pkgs/by-name/ts/tsduck/package.nix
@@ -18,6 +18,8 @@
   librist,
   openssl,
   srt,
+  editline,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,12 +45,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     curl
+    editline
     glibcLocales
     jdk
     libedit
     librist
     openssl
     srt
+    zlib
   ];
 
   enableParallelBuilding = true;
