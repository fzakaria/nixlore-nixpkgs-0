From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3.pkgs.beets: remove sphinx man pages
Date: Sun, 01 Mar 2026 20:56:23 +0000
Message-ID: <495609.patch.68f1afdb4d8a@nixpkgs.nixlore.dev>
In-Reply-To: <495609@nixpkgs.nixlore.dev>
References: <495609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495609/commits/68f1afdb4d8a88a29ae113eacff48b78fdb7913d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are optional, and `sphinx-toolbox` requires `autodocsumm` which is
broken due to lack of support for sphinx 9. Relevant issues:

- https://github.com/NixOS/nixpkgs/issues/493540#issuecomment-3979235580
- https://github.com/sphinx-toolbox/sphinx-toolbox/issues/197
- https://github.com/Chilipp/autodocsumm/issues/108
---
 .../python-modules/beets/default.nix          | 22 -------------------
 1 file changed, 22 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 328a2ccd7c19..fa41be45ee56 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -52,11 +52,6 @@
 
   # native
   gobject-introspection,
-  sphinxHook,
-  sphinx-design,
-  sphinx-copybutton,
-  sphinx-toolbox,
-  pydata-sphinx-theme,
 
   # buildInputs
   gst_all_1,
@@ -161,11 +156,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [
     gobject-introspection
-    sphinxHook
-    sphinx-design
-    sphinx-copybutton
-    sphinx-toolbox
-    pydata-sphinx-theme
   ]
   ++ extraNativeBuildInputs;
 
@@ -177,19 +167,7 @@ buildPythonPackage (finalAttrs: {
 
   outputs = [
     "out"
-    "doc"
-    "man"
   ];
-  sphinxBuilders = [
-    "html"
-    "man"
-  ];
-  # Causes an installManPage error. Not clear why this directory gets generated
-  # with the manpages. The same directory is observed correctly in
-  # $doc/share/doc/beets-${version}/html
-  preInstallSphinx = ''
-    rm -r .sphinx/man/man/_sphinx_design_static
-  '';
 
   postInstall = ''
     mkdir -p $out/share/zsh/site-functions
