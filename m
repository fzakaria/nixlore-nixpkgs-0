From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercurial: refactor wrapping
Date: Tue, 12 May 2026 18:01:55 +0000
Message-ID: <519499.patch.cc6474535af0@nixpkgs.nixlore.dev>
In-Reply-To: <519499@nixpkgs.nixlore.dev>
References: <519499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519499/commits/cc6474535af06a1d5a5b227b4011c421d94de4f4
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the original way double-wrapped `hg` which was already wrapped by the
Python builder. additionally, added Tk to `buildInputs`, so that Tk is
patched in `bin/hgk`'s shebang instead of the wrapper
---
 pkgs/by-name/me/mercurial/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 9f95b0a2bc52..f6347747d9e7 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   python3Packages,
-  makeWrapper,
   gettext,
   installShellFiles,
   re2Support ? true,
@@ -73,7 +72,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ++ lib.optional gitSupport pygit2
     ++ lib.optional highlightSupport pygments;
   nativeBuildInputs = [
-    makeWrapper
     gettext
     installShellFiles
     setuptools
@@ -91,6 +89,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]
   ++ lib.optionals rustSupport [
     zstd
+  ]
+  ++ lib.optionals guiSupport [
+    tk
   ];
 
   makeFlags = [ "PREFIX=$(out)" ] ++ lib.optional rustSupport "PURE=--rust";
@@ -104,16 +105,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
       hgk=$out/${python.sitePackages}/hgext/hgk.py
       EOF
       # setting HG so that hgk can be run itself as well (not only hg view)
-      WRAP_TK=" --set TK_LIBRARY ${tk}/lib/${tk.libPrefix}
-                --set HG $out/bin/hg
-                --prefix PATH : ${tk}/bin "
+      wrapTk=( --set TK_LIBRARY ${tk}/lib/${tk.libPrefix}
+               --set HG $out/bin/hg )
+      makeWrapperArgs+=(''${wrapTk[@]})
+      wrapProgram $out/bin/hgk ''${wrapTk[@]}
     '')
     + ''
-      for i in $(cd $out/bin && ls); do
-        wrapProgram $out/bin/$i \
-          $WRAP_TK
-      done
-
       # copy hgweb.cgi to allow use in apache
       mkdir -p $out/share/cgi-bin
       cp -v hgweb.cgi contrib/hgweb.wsgi $out/share/cgi-bin
