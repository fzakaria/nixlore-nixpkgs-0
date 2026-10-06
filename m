From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] fityk: use lua5_5
Date: Tue, 06 Oct 2026 00:30:02 +0000
Message-ID: <570680.patch.e38fb4c02f29@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680/commits/e38fb4c02f298876a068cdd2a40a9cb2da3585d0
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream configure change that allows Lua 5.5:
https://github.com/wojdyr/fityk/commit/48456231ca58211d7bcde0d2d8ac0c29cae2ab16

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/fi/fityk/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fityk/package.nix b/pkgs/by-name/fi/fityk/package.nix
index 49eaf2911318..1804ed8e547c 100644
--- a/pkgs/by-name/fi/fityk/package.nix
+++ b/pkgs/by-name/fi/fityk/package.nix
@@ -2,10 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   wxwidgets_3_2,
   boost186,
-  lua,
+  lua5_5,
   zlib,
   bzip2,
   xylib,
@@ -14,6 +15,10 @@
   swig,
 }:
 
+let
+  lua = lua5_5;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "fityk";
   version = "1.3.2";
@@ -25,6 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-m2RaZMYT6JGwa3sOUVsBIzCdZetTbiygaInQWoJ4m1o=";
   };
 
+  patches = [
+    # Detect Lua 5.5
+    (fetchpatch {
+      url = "https://github.com/wojdyr/fityk/commit/48456231ca58211d7bcde0d2d8ac0c29cae2ab16.patch";
+      hash = "sha256-MGbgIK2p6fmpW6A9+2lvIrvdGF6P1GZHpqrRqsylK6M=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     lua
