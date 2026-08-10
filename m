From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/36] scid-vs-pc: use finalAttrs, --replace-fail
Date: Mon, 10 Aug 2026 13:22:18 +0000
Message-ID: <551143.patch.6f89c52f7845@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/6f89c52f784536d0c239675d4da341e1db0bd1dc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scid-vs-pc/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sc/scid-vs-pc/package.nix b/pkgs/by-name/sc/scid-vs-pc/package.nix
index 5370f5084667..b55ad69aff39 100644
--- a/pkgs/by-name/sc/scid-vs-pc/package.nix
+++ b/pkgs/by-name/sc/scid-vs-pc/package.nix
@@ -10,19 +10,18 @@
   makeDesktopItem,
 }:
 
-tcl.mkTclDerivation rec {
+tcl.mkTclDerivation (finalAttrs: {
   pname = "scid-vs-pc";
   version = "4.27";
 
   src = fetchurl {
-    url = "mirror://sourceforge/scidvspc/scid_vs_pc-${version}.tgz";
+    url = "mirror://sourceforge/scidvspc/scid_vs_pc-${finalAttrs.version}.tgz";
     hash = "sha256-aWN1w46dOW7VMACs8huvUsACtk3ggIS6BZ51BM9k+VM=";
   };
 
   postPatch = ''
     substituteInPlace configure Makefile.conf \
-      --replace "~/.fonts" "$out/share/fonts/truetype/Scid" \
-      --replace "which fc-cache" "false"
+      --replace-fail "~/.fonts" "$out/share/fonts/truetype/Scid"
   '';
 
   nativeBuildInputs = [
@@ -55,7 +54,7 @@ tcl.mkTclDerivation rec {
     name = "scid-vs-pc";
     desktopName = "Scid vs. PC";
     genericName = "Chess Database";
-    comment = meta.description;
+    comment = finalAttrs.meta.description;
     icon = "scid";
     exec = "scid";
     categories = [
@@ -72,4 +71,4 @@ tcl.mkTclDerivation rec {
     maintainers = [ lib.maintainers.paraseba ];
     platforms = lib.platforms.linux;
   };
-}
+})
