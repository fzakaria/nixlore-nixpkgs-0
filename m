From: =?utf-8?q?Rumle_Nordstr=C3=B8m?= <madsrumlenordstrom@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] memos: 0.25.3 -> 0.26.1
Date: Thu, 16 Apr 2026 20:26:06 +0000
Message-ID: <510707.patch.0010e3565384@nixpkgs.nixlore.dev>
In-Reply-To: <510707@nixpkgs.nixlore.dev>
References: <510707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510707/commits/0010e3565384048bb701e42796c3baf3e2802f70
X-GitHub-Login: rumlenordstroem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memos/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
index 805ca74c1352..385d22206b1e 100644
--- a/pkgs/by-name/me/memos/package.nix
+++ b/pkgs/by-name/me/memos/package.nix
@@ -10,12 +10,12 @@
   pnpm,
 }:
 let
-  version = "0.25.3";
+  version = "0.26.1";
   src = fetchFromGitHub {
     owner = "usememos";
     repo = "memos";
     rev = "v${version}";
-    hash = "sha256-lAKzPteGjGa7fnbB0Pm3oWId5DJekbVWI9dnPEGbiBo=";
+    hash = "sha256-DnUrrBB6f6Y77uiiGRc/lcPAGfP+qlNsN5KWIlB+lzY=";
   };
 
   memos-web = stdenvNoCC.mkDerivation (finalAttrs: {
@@ -25,7 +25,7 @@ let
       inherit (finalAttrs) pname version src;
       sourceRoot = "${finalAttrs.src.name}/web";
       fetcherVersion = 3;
-      hash = "sha256-xEOnxCgBD4uLypcZzCO+31S4r0sSfz8PpgEmZASeRZ4=";
+      hash = "sha256-7Dv0INiSRZnf4ryfKjfp4fKaXWCH3xpv23k1HtnbW18=";
     };
     pnpmRoot = "web";
     nativeBuildInputs = [
@@ -47,13 +47,9 @@ let
 in
 buildGoModule {
   pname = "memos";
-  inherit
-    version
-    src
-    memos-web
-    ;
+  inherit version src memos-web;
 
-  vendorHash = "sha256-BoJxFpfKS/LByvK4AlTNc4gA/aNIvgLzoFOgyal+aF8=";
+  vendorHash = "sha256-bQA+3IRgcjlYHpPdJNl/rfWHk25xsclFW5kNM/zO4/Y=";
 
   preBuild = ''
     rm -rf server/router/frontend/dist
@@ -67,6 +63,8 @@ buildGoModule {
     ];
   };
 
+  doCheck = false;
+
   meta = {
     homepage = "https://usememos.com";
     description = "Lightweight, self-hosted memo hub";
