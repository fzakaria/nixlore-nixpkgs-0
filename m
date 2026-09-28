From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspell: 1.7.3 -> 1.7.5
Date: Mon, 28 Sep 2026 20:45:41 +0000
Message-ID: <568014.patch.ac95ac9c5d36@nixpkgs.nixlore.dev>
In-Reply-To: <568014@nixpkgs.nixlore.dev>
References: <568014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568014/commits/ac95ac9c5d3647f8ee5cebeba899637040fd0a18
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/hunspell/hunspell/releases/tag/v1.7.4
- https://github.com/hunspell/hunspell/releases/tag/v1.7.5
---
 ...ok-in-XDG_DATA_DIRS-for-dictionaries.patch | 37 -------------------
 pkgs/by-name/hu/hunspell/package.nix          |  6 +--
 2 files changed, 2 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/hu/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch

diff --git a/pkgs/by-name/hu/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch b/pkgs/by-name/hu/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch
deleted file mode 100644
index 4607f8b8ee09..000000000000
--- a/pkgs/by-name/hu/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 8c67f314de2684d77315eecd99ef091d441f17dd Mon Sep 17 00:00:00 2001
-From: Matthew Bauer <mjbauer95@gmail.com>
-Date: Wed, 24 Jul 2019 15:35:18 -0400
-Subject: [PATCH] Make hunspell look in XDG_DATA_DIRS for dictionaries
-
-Some dictionaries may exist but only show up under XDG_DATA_DIRS. For
-instance, $HOME/.local/share/hunspell could contain some dictionaries.
-
-This patch adds each directory in the hunspell subdir of each
-XDG_DATA_DIRS to the lookup path.
-
-Upstream pr is available at: https://github.com/hunspell/hunspell/pull/637
----
- src/tools/hunspell.cxx | 7 +++++++
- 1 file changed, 7 insertions(+)
-
-diff --git a/src/tools/hunspell.cxx b/src/tools/hunspell.cxx
-index 690e34a..6cd127e 100644
---- a/src/tools/hunspell.cxx
-+++ b/src/tools/hunspell.cxx
-@@ -2044,6 +2044,13 @@ int main(int argc, char** argv) {
-     if (getenv("DICPATH")) {
-       path_std_str.append(getenv("DICPATH")).append(PATHSEP);
-     }
-+    if (getenv("XDG_DATA_DIRS")) {
-+      char* dir = strtok(getenv("XDG_DATA_DIRS"), ":");
-+      while (dir != NULL) {
-+        path_std_str.append(dir).append("/hunspell:");
-+        dir = strtok(NULL, ":");
-+      }
-+    }
-     path_std_str.append(LIBDIR).append(PATHSEP);
-     if (HOME) {
-       const char * userooodir[] = USEROOODIR;
--- 
-2.22.0
-
diff --git a/pkgs/by-name/hu/hunspell/package.nix b/pkgs/by-name/hu/hunspell/package.nix
index 3414a43b2e29..7690d93c9c52 100644
--- a/pkgs/by-name/hu/hunspell/package.nix
+++ b/pkgs/by-name/hu/hunspell/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hunspell";
-  version = "1.7.3";
+  version = "1.7.5";
 
   outputs = [
     "bin"
@@ -26,11 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "hunspell";
     repo = "hunspell";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NoLlH+4Hb6w+HYl2fSBzroav1Pb3GojFSTJGBxlteBM=";
+    hash = "sha256-K7r7t1ZIy1/LD1c24hpPEG8/+M9lmuwo2yVJ08I3YPE=";
   };
 
-  patches = [ ./0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch ];
-
   postPatch = ''
     patchShebangs tests
   '';
