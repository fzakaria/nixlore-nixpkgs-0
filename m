From: "Ron Yutkin" <ron@yutk.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lyx: add withDicts options to install hunspell dictionaries
Date: Fri, 19 Dec 2025 09:01:55 +0000
Message-ID: <472316.patch.53ed567aace5@nixpkgs.nixlore.dev>
In-Reply-To: <472316@nixpkgs.nixlore.dev>
References: <472316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472316/commits/53ed567aace53fd81d723d26de5d3773f00349a3
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass through `withDicts` attribute to allow users to install Hunspell
dictionaries without creating an overlay

Add `longDescription` to meta with a usage example of the withDicts
attribute and add a note about language support
---
 pkgs/applications/misc/lyx/default.nix | 34 +++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lyx/default.nix b/pkgs/applications/misc/lyx/default.nix
index 76f3e6059e40..69b23f75f56e 100644
--- a/pkgs/applications/misc/lyx/default.nix
+++ b/pkgs/applications/misc/lyx/default.nix
@@ -10,9 +10,13 @@
   wrapQtAppsHook,
   qtsvg,
   hunspell,
+  callPackage,
   makeWrapper, # , mythes, boost
+  lyxHunspellDicts ? (ds: [ ]),
 }:
-
+let
+  hunspellWithDicts = hunspell.withDicts lyxHunspellDicts;
+in
 stdenv.mkDerivation rec {
   version = "2.4.4";
   pname = "lyx";
@@ -22,6 +26,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-/6zTdIDzIPPz+PMERf5AiX6d9EyU7oe6BBPjZAhvS5A=";
   };
 
+  passthru = {
+    withDicts = lyxHunspellDicts: (callPackage ./default.nix { inherit lyxHunspellDicts; });
+  };
+
   # LaTeX is used from $PATH, as people often want to have it with extra pkgs
   nativeBuildInputs = [
     pkg-config
@@ -36,6 +44,7 @@ stdenv.mkDerivation rec {
     file # for libmagic
     bc
     hunspell # enchant
+    hunspellWithDicts # User configured hunspell dictionaries for spell checking
   ];
 
   configureFlags = [
@@ -54,8 +63,31 @@ stdenv.mkDerivation rec {
   # python is run during runtime to do various tasks
   qtWrapperArgs = [ " --prefix PATH : ${python3}/bin" ];
 
+  installPhase = ''
+    make install
+    ln -sf ${hunspellWithDicts}/share/hunspell $out/share/lyx/dicts
+  '';
+
   meta = {
     description = "WYSIWYM frontend for LaTeX, DocBook";
+    longDescription = ''
+      WYSIWYM frontend for LaTeX, DocBook
+
+      To install dictionaries for LyX's spell checker use the Hunspell
+      syntax, e.g.
+      ```nix
+      buildInputs = with pkgs; [
+        (lyx.withDicts (ds: with ds; [en_US]))
+      ];
+      ```
+
+      To install language support for languages other than English,
+      install the LaTeX package corresponding to your language
+      `texlivePackages.collection-lang*` then follow any other instructions
+      on the LyX Wiki for your language.
+      If they don't work quite as well or don't exist, try to search
+      "<name of major university in your country> lyx manual".
+    '';
     homepage = "https://www.lyx.org";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.vcunat ];
