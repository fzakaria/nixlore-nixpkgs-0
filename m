From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trellis: unstable-2022-09-14 -> unstable-2025-01-30
Date: Mon, 23 Feb 2026 17:29:54 +0000
Message-ID: <493397.patch.0757a06c81e8@nixpkgs.nixlore.dev>
In-Reply-To: <493397@nixpkgs.nixlore.dev>
References: <493397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493397/commits/0757a06c81e807a4f34606da4eaff6b1f90d9de5
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the main prjtrellis repository and its associated
database to the latest commits.

Main rev: e821bcbecdc997d71766836a200e16b27535a835
DB rev: 015e0330630d7c238c0e4f2cdd9c8157eb78c54a
---
 pkgs/by-name/tr/trellis/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tr/trellis/package.nix b/pkgs/by-name/tr/trellis/package.nix
index 303a6594383a..f479210e2365 100644
--- a/pkgs/by-name/tr/trellis/package.nix
+++ b/pkgs/by-name/tr/trellis/package.nix
@@ -8,30 +8,30 @@
 }:
 
 let
-  rev = "488f4e71073062de314c55a037ede7cf03a3324c";
+  rev = "e821bcbecdc997d71766836a200e16b27535a835";
   # git describe --tags
-  realVersion = "1.2.1-14-g${builtins.substring 0 7 rev}";
+  realVersion = "1.4-12-g${builtins.substring 0 7 rev}";
 
   main_src = fetchFromGitHub {
     owner = "YosysHQ";
     repo = "prjtrellis";
     inherit rev;
-    hash = "sha256-Blbu+0rlM/3izbF0XCvkNpSAND0IclWEwK7anzyrpvw=";
+    hash = "sha256-RyCZTdiF8kFBNGWJnwALjF0fXrZm3OvSM0sdL6ljlYU=";
     name = "trellis";
   };
 
   database_src = fetchFromGitHub {
     owner = "YosysHQ";
     repo = "prjtrellis-db";
-    rev = "35d900a94ff0db152679a67bf6e4fbf40ebc34aa";
-    hash = "sha256-r6viR8y9ZjURGNbsa0/YY8lzy9kGzjuu408ntxwpqm0=";
+    rev = "015e0330630d7c238c0e4f2cdd9c8157eb78c54a";
+    hash = "sha256-1VpxI0RHZSiWdQPCgsEWQ3hqzy5F1YV7ZOGL3kK18XM=";
     name = "trellis-database";
   };
 
 in
 stdenv.mkDerivation {
   pname = "trellis";
-  version = "unstable-2022-09-14";
+  version = "unstable-2025-01-30";
 
   srcs = [
     main_src
@@ -52,7 +52,6 @@ stdenv.mkDerivation {
 
   preConfigure = ''
     rmdir database && ln -sfv ${database_src} ./database
-
     cd libtrellis
   '';
 
