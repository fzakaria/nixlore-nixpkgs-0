From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_c-intro-and-ref:_0-unstable-2025-03-09_=E2=86=92_0.?= =?utf-8?q?1?=
Date: Fri, 25 Jul 2025 01:09:11 +0000
Message-ID: <428197.patch.0a5db9454015@nixpkgs.nixlore.dev>
In-Reply-To: <428197@nixpkgs.nixlore.dev>
References: <428197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428197/commits/0a5db94540156c27b105bfc3e212c7ecd9f845ba
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses the GNU archive mirror instead of cgit snapshot and reworks
package code to match the same outputs as the previous version.

Removes `passthru.updateScript` and `meta.changelog`
---
 pkgs/by-name/c-/c-intro-and-ref/package.nix | 60 ++++++++++-----------
 1 file changed, 27 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
index 18d99ff9cabb..184bf3caa5c4 100644
--- a/pkgs/by-name/c-/c-intro-and-ref/package.nix
+++ b/pkgs/by-name/c-/c-intro-and-ref/package.nix
@@ -1,58 +1,53 @@
 {
   lib,
   stdenv,
-  fetchFromSavannah,
+  fetchurl,
+  autoreconfHook,
   texinfo,
   texliveBasic,
-  ghostscript,
-  unstableGitUpdater,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-intro-and-ref";
-  version = "0-unstable-2025-03-09";
+  version = "0.1";
 
-  src = fetchFromSavannah {
-    repo = "c-intro-and-ref";
-    rev = "11723f5d07331708985dfd3eb9b05163dde990e5";
-    hash = "sha256-quTeOQKTX/Aq78vMJPsjVQyisADzWm9mtLE1HoJByl4=";
+  src = fetchurl {
+    url = "mirror://gnu/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-45mtnlyz2RuYUk4Jza+lZGGBxezpiRS/v70xx1iKxEQ=";
   };
 
   nativeBuildInputs = [
+    autoreconfHook
     texinfo
-    ghostscript
     texliveBasic
   ];
 
+  # Remove pre-built documentaton artifacts
+  postConfigure = ''
+    make clean
+  '';
+
   buildFlags = [
-    "c.info"
     "c.dvi"
-    "c.pdf"
-    # FIXME: Not a HASH reference at (texinfo)/share/texinfo/Texinfo/Convert/DocBook.pm
-    # "c.doc"
     "c.html"
-    "c.html.d"
-    "c.txt"
   ];
 
-  installPhase = ''
-    runHook preInstall
-    dst_info=$out/share/info
-    dst_doc=$out/share/doc/c-intro-and-ref
-    mkdir -p $dst_info
-    mkdir -p $dst_doc
-
-    cp -prv -t $dst_info \
-        c.info c.info-*
-    cp -prv -t $dst_doc \
-        c.dvi \
-        c.pdf \
-        c.html \
-        c.html.d \
-        c.txt
-    runHook postInstall
+  # Build missing targets
+  postBuild = ''
+    makeinfo --html --no-split c.texi -o c.htm
+    makeinfo --plaintext c.texi -o c.txt
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  # FIXME: Not a HASH reference at (texinfo)/share/texinfo/Texinfo/Convert/DocBook.pm
+  # Occurs when building "c.doc"
+  # makeinfo --docbook c.texi -o c.doc
+
+  # Install missing targets
+  postInstall = ''
+    install -Dm644 c.htm $out/share/doc/c-intro-and-ref/c.html
+    install -Dm644 c.txt -t $out/share/doc/c-intro-and-ref/
+    install -Dm644 c.html/* -t $out/share/doc/c-intro-and-ref/c.html.d/
+    install -Dm644 c.dvi -t $out/share/doc/c-intro-and-ref/
+  '';
 
   meta = {
     description = "GNU C Language Intro and Reference Manual";
@@ -63,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
       a reference manual.
     '';
     homepage = "https://www.gnu.org/software/c-intro-and-ref/";
-    changelog = "https://git.savannah.nongnu.org/cgit/c-intro-and-ref.git/plain/ChangeLog?id=${finalAttrs.src.rev}";
     license = lib.licenses.fdl13Plus;
     maintainers = with lib.maintainers; [
       normalcea
