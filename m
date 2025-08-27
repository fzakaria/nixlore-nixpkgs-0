From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_025/100]_webkitgtk=5F6=5F0:_2.52.1_=E2=86=92_2.52.2?=
Date: Wed, 27 Aug 2025 08:49:19 +0000
Message-ID: <437452.patch.4c24c16d32ec@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/4c24c16d32ec00649b62e11d54a9686b5fcd468e
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://webkitgtk.org/2026/04/13/webkitgtk2.52.2-released.html
https://github.com/WebKit/WebKit/compare/webkitgtk-2.52.1...webkitgtk-2.52.2
(cherry picked from commit f8e8e6bb178640c6329f0a6cf5ffa7abd4b4cc8d)
---
 pkgs/development/libraries/webkitgtk/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index cf4168ede4c8..d29176f4f76d 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -86,7 +86,7 @@ in
 # https://webkitgtk.org/2024/10/04/webkitgtk-2.46.html recommends building with clang.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "webkitgtk";
-  version = "2.52.1";
+  version = "2.52.2";
   name = "webkitgtk-${finalAttrs.version}+abi=${abiVersion}";
 
   outputs = [
@@ -101,7 +101,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://webkitgtk.org/releases/webkitgtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-I459UyBbFABK3X7rQpPJTW+/cJez7+987lUZ5cEhqQQ=";
+    hash = "sha256-Bd4rRIdLotraV1X4mM+1N4PDFz+RtGNo+i3MxYSXKrs=";
   };
 
   patches = lib.optionals clangStdenv.hostPlatform.isLinux [
@@ -119,12 +119,11 @@ clangStdenv.mkDerivation (finalAttrs: {
       name = "fix_ftbfs_riscv64.patch";
     })
 
-    # Fix webkitgtk_4_1 build
-    # WebKitDOMDOMWindow.cpp:1085:10: error: variable has incomplete type 'void'
-    # https://bugs.webkit.org/show_bug.cgi?id=310915
+    # Fix FTBFS on platforms that don't use Skia
+    # https://bugs.webkit.org/show_bug.cgi?id=312160
     (fetchpatch {
-      url = "https://github.com/WebKit/WebKit/commit/40c315ca7b3ad6ae5c98d72a6927b3a75b43cb46.patch";
-      hash = "sha256-xGPi5p2XhDxpd4NtZMrd1JbHvV2fey6V3eH0fgy6ifY=";
+      url = "https://github.com/WebKit/WebKit/commit/36df921c686c07f2b20e3eed20afad5471b96897.patch";
+      hash = "sha256-iYOs1V/p02XHtytw+r1+TyW08pk6PgUH76U1fXG8w34=";
     })
   ];
 
