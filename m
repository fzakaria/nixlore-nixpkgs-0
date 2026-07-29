From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] river: 0.4.5 -> 0.4.6
Date: Wed, 29 Jul 2026 22:51:32 +0000
Message-ID: <547238.patch.cb99623b8f79@nixpkgs.nixlore.dev>
In-Reply-To: <547238@nixpkgs.nixlore.dev>
References: <547238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547238/commits/cb99623b8f792e6f67f0288c76cad473baa4a398
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/river/river/releases/tag/v0.4.6
Diff: https://codeberg.org/river/river/compare/v0.4.5...v0.4.6
---
 pkgs/by-name/ri/river/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
index a7c4db8f6941..413c3a186a7f 100644
--- a/pkgs/by-name/ri/river/package.nix
+++ b/pkgs/by-name/ri/river/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromCodeberg,
-  fetchpatch,
   libGL,
   libx11,
   libevdev,
@@ -28,7 +27,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "river";
-  version = "0.4.5";
+  version = "0.4.6";
   __structuredAttrs = true;
 
   outputs = [ "out" ] ++ lib.optionals withManpages [ "man" ];
@@ -37,17 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "river";
     repo = "river";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q4JAlr9/ex+BEgktBmFwOvZzQEAGvxXPD1QyKqyha4g=";
+    hash = "sha256-zSXiniROSgkLeFUQJY/8XbOWZ/lvnV4ZF/cEhzNpYsQ=";
   };
 
-  # this fixes aarch64 build, remove on next update
-  patches = [
-    (fetchpatch {
-      url = "https://codeberg.org/river/river/commit/8a1afd94ca477045f39bf91ac9ec31da9e9f932a.diff";
-      hash = "sha256-oBbM1meVAFb6j+qIFeG8Ol+FVFllrvFSKtvcY2q3ESs=";
-    })
-  ];
-
   strictDeps = true;
 
   zigDeps = zig.fetchDeps {
