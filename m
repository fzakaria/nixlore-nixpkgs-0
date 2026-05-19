From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] acl2: fix sema-unused-def-lambda-witharg-formal
Date: Tue, 19 May 2026 13:12:25 +0000
Message-ID: <521940.patch.77f2bd1289b4@nixpkgs.nixlore.dev>
In-Reply-To: <521940@nixpkgs.nixlore.dev>
References: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940/commits/77f2bd1289b47662480e72b95947ea7a36560a02
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/ac/acl2/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ac/acl2/package.nix b/pkgs/by-name/ac/acl2/package.nix
index 78929aaf06ae..dfbd7daf3255 100644
--- a/pkgs/by-name/ac/acl2/package.nix
+++ b/pkgs/by-name/ac/acl2/package.nix
@@ -18,15 +18,15 @@
   z3,
   python3,
   certifyBooks ? true,
-}@args:
+}:
 
 let
   # Disable immobile space so we don't run out of memory on large books, and
   # supply 2GB of dynamic space to avoid exhausting the heap while building the
   # ACL2 system itself; see
   # https://www.cs.utexas.edu/users/moore/acl2/current/HTML/installation/requirements.html#Obtaining-SBCL
-  sbcl' = args.sbcl.overrideAttrs { disableImmobileSpace = true; };
-  sbcl = runCommandLocal args.sbcl.name { nativeBuildInputs = [ makeWrapper ]; } ''
+  sbcl' = sbcl.overrideAttrs { disableImmobileSpace = true; };
+  sbclWrapped = runCommandLocal sbcl.name { nativeBuildInputs = [ makeWrapper ]; } ''
     makeWrapper ${sbcl'}/bin/sbcl $out/bin/sbcl \
       --add-flags "--dynamic-space-size 2000"
   '';
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     # ACL2 itself only needs a Common Lisp compiler/interpreter:
-    sbcl
+    sbclWrapped
   ]
   ++ lib.optionals certifyBooks [
     # To build community books, we need Perl and a couple of utilities:
@@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
 
   preBuild = "mkdir -p $HOME";
   makeFlags = [
-    "LISP=${sbcl}/bin/sbcl"
+    "LISP=${sbclWrapped}/bin/sbcl"
     "ACL2_MAKE_LOG=NONE"
   ];
 
@@ -125,7 +125,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    ln -s $out/share/${pname}/saved_acl2           $out/bin/${pname}
+    ln -s $out/share/${pname}/saved_acl2            $out/bin/${pname}
   ''
   + lib.optionalString certifyBooks ''
     ln -s $out/share/${pname}/books/build/cert.pl  $out/bin/${pname}-cert
