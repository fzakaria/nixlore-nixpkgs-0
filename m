From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pairdrop: use finalAttrs, use tag for src, add changelog
Date: Wed, 28 Oct 2026 22:15:26 +0000
Message-ID: <580254.patch.f04ad06f5ef5@nixpkgs.nixlore.dev>
In-Reply-To: <580254@nixpkgs.nixlore.dev>
References: <580254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580254/commits/f04ad06f5ef5b2e1cc29744182911adc76ed58cd
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pairdrop/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pairdrop/package.nix b/pkgs/by-name/pa/pairdrop/package.nix
index 2a5e0150cfb0..eb8312fda904 100644
--- a/pkgs/by-name/pa/pairdrop/package.nix
+++ b/pkgs/by-name/pa/pairdrop/package.nix
@@ -6,17 +6,18 @@
   nodejs,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "pairdrop";
   version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "schlagmichdoch";
     repo = "PairDrop";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-LvrBIdBjb4M2LidEJVCdK2uYydsJY+Cr5eXdfbS46dk=";
   };
 
+  inherit nodejs;
   npmDepsHash = "sha256-Ovi5RzWPCVk6LkZ33Anb8abkyu+IrEaCXE/etBgsHYU=";
 
   dontNpmBuild = true;
@@ -44,6 +45,7 @@ buildNpmPackage rec {
   };
 
   meta = {
+    changelog = "https://github.com/schlagmichdoch/PairDrop/releases/tag/${finalAttrs.src.tag}";
     description = "Local file sharing in your browser";
     mainProgram = "pairdrop";
     longDescription = ''
@@ -56,4 +58,4 @@ buildNpmPackage rec {
       diogotcorreia
     ];
   };
-}
+})
