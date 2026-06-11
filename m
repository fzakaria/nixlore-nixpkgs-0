From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jasterix: fix tests
Date: Thu, 11 Jun 2026 06:02:25 +0000
Message-ID: <530604.patch.f55d4205a5c1@nixpkgs.nixlore.dev>
In-Reply-To: <530604@nixpkgs.nixlore.dev>
References: <530604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530604/commits/f55d4205a5c1c0c5e43c4d6e6efbe3548cd9d5bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38248076ac1edbe81c517028be33ecb320467d5a)
---
 pkgs/by-name/ja/jasterix/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jasterix/package.nix b/pkgs/by-name/ja/jasterix/package.nix
index 77dfdaf99f07..9b804aaabd26 100644
--- a/pkgs/by-name/ja/jasterix/package.nix
+++ b/pkgs/by-name/ja/jasterix/package.nix
@@ -1,9 +1,9 @@
 {
-  applyPatches,
   boost,
   catch2_3,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   lib,
   libarchive,
   libpcap,
@@ -24,6 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-df5tByZwtQLdV0UlSo1WkgyoF3hReU/mN74V2WL6zoI=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "jasterix-fix-tests.patch";
+      url = "https://github.com/OpenATSGmbH/jASTERIX/commit/b79e59c042ebb7eee31f50a7ed48840bcec50429.patch";
+      hash = "sha256-V0/nMJGb8ZB/Z6bKvyZnic57HXAsUAHXgyVq+D4yFDw=";
+    })
+  ];
+
   # Disable boost-stacktrace_backtrace, which is an optional dependency and not yet available in Nix.
   postPatch = ''
     sed -i 's/\(find_package .*\) stacktrace_backtrace/\1/' CMakeLists.txt
@@ -54,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl.dev
   ];
 
-  doCheck = false; # The tests require ASTERIX files that are not publicly provided
+  doCheck = true;
 
   strictDeps = true;
   __structuredAttrs = true;
