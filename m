From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isabelle: use default CVC5
Date: Fri, 13 Mar 2026 14:10:29 +0000
Message-ID: <499566.patch.e7a7ebfe7106@nixpkgs.nixlore.dev>
In-Reply-To: <499566@nixpkgs.nixlore.dev>
References: <499566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499566/commits/e7a7ebfe7106b1b40dd26becf3f0c1daf723e089
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 05c1c1eeabb9..8b5633801905 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -102,16 +102,6 @@ let
     '';
   };
 
-  cvc5' = cvc5.overrideAttrs {
-    version = "1.2.0";
-    src = fetchFromGitHub {
-      owner = "cvc5";
-      repo = "cvc5";
-      tag = "cvc5-1.2.0";
-      hash = "sha256-Um1x+XgQ5yWSoqtx1ZWbVAnNET2C4GVasIbn0eNfico=";
-    };
-  };
-
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "isabelle";
@@ -144,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
     vampire'
     eprover-ho
     net-tools
-    cvc5'
+    cvc5
     csdp
   ];
 
@@ -188,9 +178,9 @@ stdenv.mkDerivation (finalAttrs: {
     EOF
 
     cat >contrib/cvc5-*/etc/settings <<EOF
-      CVC5_HOME=${cvc5'}
-      CVC5_VERSION=${cvc5'.version}
-      CVC5_SOLVER=${cvc5'}/bin/cvc5
+      CVC5_HOME=${cvc5}
+      CVC5_VERSION=${cvc5.version}
+      CVC5_SOLVER=${cvc5}/bin/cvc5
       CVC5_INSTALLED=yes
     EOF
 
@@ -349,7 +339,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     vampire = vampire';
     polyml = polyml';
-    cvc5 = cvc5';
+    cvc5 = cvc5;
     sha1 = sha1;
     withComponents =
       f:
