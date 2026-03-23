From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lp_solve: refactor
Date: Mon, 23 Mar 2026 15:33:10 +0000
Message-ID: <502682.patch.09a85412e03f@nixpkgs.nixlore.dev>
In-Reply-To: <502682@nixpkgs.nixlore.dev>
References: <502682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502682/commits/09a85412e03fd08839a38a6aa2d5da1e6e026d13
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lp_solve/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lp/lp_solve/package.nix b/pkgs/by-name/lp/lp_solve/package.nix
index 195c3ac3bcd8..cadd82feb7f0 100644
--- a/pkgs/by-name/lp/lp_solve/package.nix
+++ b/pkgs/by-name/lp/lp_solve/package.nix
@@ -10,13 +10,13 @@
   binutils,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lp_solve";
   version = "5.5.2.11";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/lpsolve/lpsolve/${version}/lp_solve_${version}_source.tar.gz";
-    sha256 = "sha256-bUq/9cxqqpM66ObBeiJt8PwLZxxDj2lxXUHQn+gfkC8=";
+    url = "mirror://sourceforge/project/lpsolve/lpsolve/${finalAttrs.version}/lp_solve_${finalAttrs.version}_source.tar.gz";
+    hash = "sha256-bUq/9cxqqpM66ObBeiJt8PwLZxxDj2lxXUHQn+gfkC8=";
   };
 
   nativeBuildInputs =
@@ -81,4 +81,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
-}
+})
