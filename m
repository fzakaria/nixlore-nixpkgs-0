From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/68] wallabag: refactor
Date: Fri, 06 Feb 2026 21:30:35 +0000
Message-ID: <487760.patch.ee9bd1483322@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/ee9bd1483322e96dcc667cc9711386c0754efca8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/wa/wallabag/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wa/wallabag/package.nix b/pkgs/by-name/wa/wallabag/package.nix
index 07f4247f9014..9ddfeb253cf9 100644
--- a/pkgs/by-name/wa/wallabag/package.nix
+++ b/pkgs/by-name/wa/wallabag/package.nix
@@ -14,16 +14,13 @@
 # After a package upgrade, empty the `var/cache` folder or unexpected
 # error will occur.
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "wallabag";
   version = "2.6.14";
-in
-stdenv.mkDerivation {
-  inherit pname version;
 
   # Release tarball includes vendored files
   src = fetchurl {
-    url = "https://github.com/wallabag/wallabag/releases/download/${version}/wallabag-${version}.tar.gz";
+    url = "https://github.com/wallabag/wallabag/releases/download/${finalAttrs.version}/wallabag-${finalAttrs.version}.tar.gz";
     hash = "sha256-AEk0WuxZfazo4r4shcK453RCF/4V/VMDvKs4EXGe/w0=";
   };
 
@@ -51,8 +48,8 @@ stdenv.mkDerivation {
     '';
     license = lib.licenses.mit;
     homepage = "https://wallabag.org";
-    changelog = "https://github.com/wallabag/wallabag/releases/tag/${version}";
+    changelog = "https://github.com/wallabag/wallabag/releases/tag/${finalAttrs.version}";
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
