From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moreutils: enable structuredAttrs, use finalAttrs, use lib.getExe
Date: Fri, 14 Aug 2026 15:22:31 +0000
Message-ID: <552679.patch.38e170b7e1c6@nixpkgs.nixlore.dev>
In-Reply-To: <552679@nixpkgs.nixlore.dev>
References: <552679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552679/commits/38e170b7e1c6b098c5d0264b6025d8f0bd533780
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/moreutils/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/moreutils/default.nix b/pkgs/tools/misc/moreutils/default.nix
index a239fee834e8..2f5c4d4014bf 100644
--- a/pkgs/tools/misc/moreutils/default.nix
+++ b/pkgs/tools/misc/moreutils/default.nix
@@ -13,13 +13,13 @@
   gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "moreutils";
   version = "0.70";
 
   src = fetchgit {
     url = "git://git.joeyh.name/moreutils";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-71ACHzzk258U4q2L7GJ59mrMZG99M7nQkcH4gHafGP0=";
   };
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   ];
 
   makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
+    "CC=${lib.getExe stdenv.cc}"
     "DOCBOOKXSL=${docbook-xsl}/xml/xsl/docbook"
     "INSTALL_BIN=install"
     "PREFIX=${placeholder "out"}"
@@ -55,6 +55,8 @@ stdenv.mkDerivation rec {
     url = "git://git.joeyh.name/moreutils";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Growing collection of the unix tools that nobody thought to write long ago when unix was young";
     homepage = "https://joeyh.name/code/moreutils/";
@@ -69,4 +71,4 @@ stdenv.mkDerivation rec {
     # its parallel executable instead of moreutils'.
     priority = (parallel.meta.priority or lib.meta.defaultPriority) + 1;
   };
-}
+})
