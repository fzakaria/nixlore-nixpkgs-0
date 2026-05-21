From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mu: 1.12.13 -> 1.14.1
Date: Thu, 21 May 2026 15:37:38 +0000
Message-ID: <522694.patch.5ad7881c7d53@nixpkgs.nixlore.dev>
In-Reply-To: <522694@nixpkgs.nixlore.dev>
References: <522694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522694/commits/5ad7881c7d53de68957c4eed6aa9a3c7032a63c1
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mu/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mu/mu/package.nix b/pkgs/by-name/mu/mu/package.nix
index 7ce80638d320..a24e1a861a14 100644
--- a/pkgs/by-name/mu/mu/package.nix
+++ b/pkgs/by-name/mu/mu/package.nix
@@ -10,7 +10,6 @@
   cld2,
   cli11,
   fmt_11,
-  coreutils,
   emacs,
   glib,
   gmime3,
@@ -20,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mu";
-  version = "1.12.13";
+  version = "1.14.1";
 
   outputs = [
     "out"
@@ -31,16 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "djcb";
     repo = "mu";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rz0bxgJtz4qHrfHRjJhnvxtFFNM89A39YH9oJ2YGC5g=";
+    hash = "sha256-P2b0JuzgoZkWXSkJWUrjkcfW9oGVPeH1p/hVKfA9Yjc=";
   };
 
   postPatch = ''
-    substituteInPlace lib/utils/mu-utils-file.cc \
-      --replace-fail "/bin/rm" "${coreutils}/bin/rm"
-    substituteInPlace lib/tests/bench-indexer.cc \
-      --replace-fail "/bin/rm" "${coreutils}/bin/rm"
-    substituteInPlace lib/mu-maildir.cc \
-      --replace-fail "/bin/mv" "${coreutils}/bin/mv"
     patchShebangs build-aux/date.py
   '';
 
@@ -76,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     (lib.strings.mesonEnable "guile" false)
+    (lib.strings.mesonEnable "scm" false)
     (lib.strings.mesonEnable "readline" false)
     (lib.strings.mesonEnable "tests" finalAttrs.doCheck)
     (lib.strings.mesonOption "lispdir" "${placeholder "mu4e"}/share/emacs/site-lisp")
