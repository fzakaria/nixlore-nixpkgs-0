From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] link-grammar: 5.10.5 -> 5.13.0
Date: Tue, 05 May 2026 20:36:50 +0000
Message-ID: <517021.patch.59ad2ae0709d@nixpkgs.nixlore.dev>
In-Reply-To: <517021@nixpkgs.nixlore.dev>
References: <517021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517021/commits/59ad2ae0709dcaead6762d6be8a66f0eb86fb277
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/link-grammar/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/link-grammar/package.nix b/pkgs/by-name/li/link-grammar/package.nix
index f380ccddf09a..c187cf1a7dda 100644
--- a/pkgs/by-name/li/link-grammar/package.nix
+++ b/pkgs/by-name/li/link-grammar/package.nix
@@ -5,17 +5,18 @@
   pkg-config,
   python3,
   flex,
-  sqlite,
   libedit,
+  pcre2,
+  sqlite,
   runCommand,
   dieHook,
 }:
 
 let
 
-  link-grammar = stdenv.mkDerivation rec {
+  link-grammar = stdenv.mkDerivation (finalAttrs: {
     pname = "link-grammar";
-    version = "5.10.5";
+    version = "5.13.0";
 
     outputs = [
       "bin"
@@ -25,8 +26,8 @@ let
     ];
 
     src = fetchurl {
-      url = "http://www.abisource.com/downloads/link-grammar/${version}/link-grammar-${version}.tar.gz";
-      sha256 = "sha256-MkcQzYEyl1/5zLU1CXMvdVhHOxwZ8XiSAAo97bhhiu0=";
+      url = "https://www.gnucash.org/link-grammar/downloads/${finalAttrs.version}/link-grammar-${finalAttrs.version}.tar.gz";
+      hash = "sha256-5qDJBd+xdfNZefA1CgzzxnyzimgZ2fK3PGhN/nKpQd8=";
     };
 
     nativeBuildInputs = [
@@ -36,8 +37,9 @@ let
     ];
 
     buildInputs = [
-      sqlite
       libedit
+      pcre2
+      sqlite
     ];
 
     configureFlags = [
@@ -64,13 +66,13 @@ let
 
     meta = {
       description = "Grammar Checking library";
-      homepage = "https://www.abisource.com/projects/link-grammar/";
-      changelog = "https://github.com/opencog/link-grammar/blob/link-grammar-${version}/ChangeLog";
+      homepage = "https://opencog.github.io/link-grammar-website/";
+      changelog = "https://github.com/opencog/link-grammar/blob/link-grammar-${finalAttrs.version}/ChangeLog";
       license = lib.licenses.lgpl21Only;
       maintainers = with lib.maintainers; [ jtojnar ];
       platforms = lib.platforms.unix;
     };
-  };
+  });
 
 in
 link-grammar
