From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] aalib: enable strictDeps and __structuredAttrs
Date: Thu, 27 Aug 2026 00:59:23 +0000
Message-ID: <556877.patch.10a4b6d1aa8b@nixpkgs.nixlore.dev>
In-Reply-To: <556877@nixpkgs.nixlore.dev>
References: <556877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556877/commits/10a4b6d1aa8bc90292e868572a645c22d191825e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aalib/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index 10aa94a07654..0810ccf1b3a1 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -8,6 +8,8 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aalib";
   version = "1.4rc5";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
     url = "mirror://sourceforge/aa-project/aalib-${finalAttrs.version}.tar.gz";
@@ -38,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure =
     # The configure script does the correct thing when 'system' is already set
-    # Export it explicitly in case __structuredAttrs is true.
+    # Export it explicitly for __structuredAttrs.
     ''
       export system
     ''
