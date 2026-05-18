From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ccsymbols: use finalAttrs
Date: Mon, 18 May 2026 22:33:47 +0000
Message-ID: <521744.patch.5ecf636f89e4@nixpkgs.nixlore.dev>
In-Reply-To: <521744@nixpkgs.nixlore.dev>
References: <521744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521744/commits/5ecf636f89e469d3e0c0775382bc8ada62048b36
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccsymbols/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cc/ccsymbols/package.nix b/pkgs/by-name/cc/ccsymbols/package.nix
index 52d3092c1779..34c9c106cd0c 100644
--- a/pkgs/by-name/cc/ccsymbols/package.nix
+++ b/pkgs/by-name/cc/ccsymbols/package.nix
@@ -6,12 +6,12 @@
   unzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ccsymbols";
   version = "2020-04-19";
 
   src = fetchurl {
-    url = "https://www.ctrl.blog/file/${version}_cc-symbols.zip";
+    url = "https://www.ctrl.blog/file/${finalAttrs.version}_cc-symbols.zip";
     hash = "sha256-hkARhb8T6VgGAybYkVuPuebjhuk1dwiBJ1bZMwvYpMY=";
   };
 
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation rec {
     unzip
   ];
 
-  passthru = { inherit pname version; };
+  passthru = { inherit (finalAttrs) pname version; };
 
   meta = {
     description = "Creative Commons symbol font";
@@ -36,4 +36,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.all;
   };
-}
+})
