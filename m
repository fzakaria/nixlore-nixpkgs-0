From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vipsdisp: 4.1.4 -> 4.2.1
Date: Mon, 30 Nov 2026 18:05:39 +0000
Message-ID: <595694.patch.9a45835373b3@nixpkgs.nixlore.dev>
In-Reply-To: <595694@nixpkgs.nixlore.dev>
References: <595694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595694/commits/9a45835373b34acc7b1ca4938746c77000afef37
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libvips/vipsdisp/compare/v4.1.4...v4.2.1

Changelog: https://github.com/libvips/vipsdisp/releases/tag/v4.2.1
---
 pkgs/by-name/vi/vipsdisp/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vi/vipsdisp/package.nix b/pkgs/by-name/vi/vipsdisp/package.nix
index 2142e5d1ead4..fbde85158466 100644
--- a/pkgs/by-name/vi/vipsdisp/package.nix
+++ b/pkgs/by-name/vi/vipsdisp/package.nix
@@ -12,15 +12,15 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vipsdisp";
-  version = "4.1.4";
+  version = "4.2.1";
 
   src = fetchFromGitHub {
     owner = "libvips";
     repo = "vipsdisp";
-    tag = "v${version}";
-    hash = "sha256-DXXDU/EtpWfNvV0PhQ+qjlxTBNERn9GGNeD00n9ejN0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AYoKeRooY2UVMOO8u8kwQYESqh7qFxUKp10EdhZA4Fg=";
   };
 
   postPatch = ''
@@ -46,10 +46,11 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://github.com/libvips/vipsdisp";
+    changelog = "https://github.com/libvips/vipsdisp/releases/tag/${finalAttrs.src.tag}";
     description = "Tiny image viewer with libvips";
     license = lib.licenses.mit;
     mainProgram = "vipsdisp";
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
-}
+})
