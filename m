From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/36] nagelfar: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:16 +0000
Message-ID: <551143.patch.0dcd6d9768c0@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/0dcd6d9768c0249b63d76f0315d277693a73e00d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nagelfar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/na/nagelfar/package.nix b/pkgs/by-name/na/nagelfar/package.nix
index b908f29a7d88..5595fbb44fe7 100644
--- a/pkgs/by-name/na/nagelfar/package.nix
+++ b/pkgs/by-name/na/nagelfar/package.nix
@@ -6,14 +6,14 @@
   tk,
 }:
 
-tcl.mkTclDerivation rec {
+tcl.mkTclDerivation (finalAttrs: {
   pname = "nagelfar";
   version = "1.3.5";
 
   src = fetchurl {
     url = "https://sourceforge.net/projects/nagelfar/files/Rel_${
-      lib.replaceString "." "" version
-    }/nagelfar${lib.replaceString "." "" version}.tar.gz";
+      lib.replaceString "." "" finalAttrs.version
+    }/nagelfar${lib.replaceString "." "" finalAttrs.version}.tar.gz";
     hash = "sha256-O6+SD7NLc+MgZxGDZdB02FkpjivON0itlFhiS+zoWyM=";
   };
 
@@ -43,4 +43,4 @@ tcl.mkTclDerivation rec {
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.nat-418 ];
   };
-}
+})
