From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] aspell: enable structuredAttrs
Date: Mon, 23 Nov 2026 18:02:55 +0000
Message-ID: <592206.patch.d1e7528f2c8b@nixpkgs.nixlore.dev>
In-Reply-To: <592206@nixpkgs.nixlore.dev>
References: <592206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592206/commits/d1e7528f2c8beacab2a6922c467c40f7b7c6b2f5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aspell/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/aspell/default.nix b/pkgs/development/libraries/aspell/default.nix
index 67435de93a74..119ed6afce65 100644
--- a/pkgs/development/libraries/aspell/default.nix
+++ b/pkgs/development/libraries/aspell/default.nix
@@ -55,12 +55,10 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  preConfigure = ''
-    configureFlagsArray=(
-      --enable-pkglibdir=$out/lib/aspell
-      --enable-pkgdatadir=$out/lib/aspell
-    );
-  '';
+  configureFlags = [
+    "--enable-pkglibdir=$(out)/lib/aspell"
+    "--enable-pkgdatadir=$(out)/lib/aspell"
+  ];
 
   # Include u-deva.cmap and u-deva.cset in the aspell package
   # to avoid conflict between 'mr' and 'hi' dictionaries as they
@@ -85,6 +83,8 @@ stdenv.mkDerivation rec {
         '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Spell checker for many languages";
     homepage = "http://aspell.net/";
