From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] aurulent-sans: use finalAttrs
Date: Mon, 18 May 2026 22:04:34 +0000
Message-ID: <521735.patch.b239b59aed02@nixpkgs.nixlore.dev>
In-Reply-To: <521735@nixpkgs.nixlore.dev>
References: <521735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521735/commits/b239b59aed020513436a198f1c31698b0c89057b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aurulent-sans/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/aurulent-sans/package.nix b/pkgs/by-name/au/aurulent-sans/package.nix
index b6d9f00fb7ed..1caec893c770 100644
--- a/pkgs/by-name/au/aurulent-sans/package.nix
+++ b/pkgs/by-name/au/aurulent-sans/package.nix
@@ -5,14 +5,14 @@
   installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "aurulent-sans";
   version = "0.1";
 
   src = fetchFromGitHub {
     owner = "deepfire";
     repo = "hartke-aurulent-sans";
-    rev = "${pname}-${version}";
+    tag = "aurulent-sans-${finalAttrs.version}";
     hash = "sha256-M/duhgqxXZJq5su9FrsGjZdm+wtO5B5meoDomde+GwY=";
   };
 
@@ -26,4 +26,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
   };
-}
+})
