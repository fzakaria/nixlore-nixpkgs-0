From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lnx: unstable-2022-06-25 -> 0.9.0-master
Date: Sat, 30 May 2026 10:58:03 +0000
Message-ID: <525914.patch.0565b9bdc5fb@nixpkgs.nixlore.dev>
In-Reply-To: <525914@nixpkgs.nixlore.dev>
References: <525914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525914/commits/0565b9bdc5fbe4f60f7aa4c577fd86dccb119066
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61ccc33e3b73a96134a585180bd12839baec910a)
---
 pkgs/by-name/ln/lnx/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ln/lnx/package.nix b/pkgs/by-name/ln/lnx/package.nix
index 095c3b0fe60b..8a99971810b9 100644
--- a/pkgs/by-name/ln/lnx/package.nix
+++ b/pkgs/by-name/ln/lnx/package.nix
@@ -1,23 +1,26 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
 }:
 
-# unstable was chosen because of an added Cargo.lock
-# revert to stable for the version after 0.9.0
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lnx";
-  version = "unstable-2022-06-25";
-  
+  version = "0.9.0-master";
+
   src = fetchFromGitHub {
     owner = "lnx-search";
     repo = "lnx";
-    rev = "2cb80f344c558bfe37f21ccfb83265bf351419d9";
-    hash = "sha256-iwoZ6xRzEDArmhWYxIrbIXRTQjOizyTsXCvMdnUrs2g=";
+    tag = finalAttrs.version;
+    hash = "sha256-J2WP+/f6g1UsjpAdCvkdSpiAyDn9dyAXEbqNfWbNbHk=";
   };
 
   cargoHash = "sha256-9fro1Dx7P+P9NTsg0gtMfr0s4TEpkZA31EFAnObiNFo=";
+
+  # mimalloc uses ATOMIC_VAR_INIT which was removed in C23 (GCC 15 default)
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=c17";
+
   meta = {
     description = "Ultra-fast, adaptable deployment of the tantivy search engine via REST";
     mainProgram = "lnx";
