From: "Vegard Bieker Matthey" <VegardMatthey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: 9.11.0 -> 9.13.0
Date: Sun, 16 Aug 2026 10:52:19 +0000
Message-ID: <553284.patch.a43feb110fdc@nixpkgs.nixlore.dev>
In-Reply-To: <553284@nixpkgs.nixlore.dev>
References: <553284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553284/commits/a43feb110fdc05145f026a5ce3fd78a55470f15c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8200b7851bd1be631958e5648f75c7f8bf7015ba)
---
 pkgs/by-name/ca/calibre/dont_build_unrar_plugin.patch | 11 ++++++-----
 pkgs/by-name/ca/calibre/package.nix                   |  9 +++++----
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/dont_build_unrar_plugin.patch b/pkgs/by-name/ca/calibre/dont_build_unrar_plugin.patch
index e88e7374431c..e501844516f7 100644
--- a/pkgs/by-name/ca/calibre/dont_build_unrar_plugin.patch
+++ b/pkgs/by-name/ca/calibre/dont_build_unrar_plugin.patch
@@ -1,12 +1,13 @@
 diff --git a/src/calibre/ebooks/metadata/archive.py b/src/calibre/ebooks/metadata/archive.py
-index 50b4750124..858e39eece 100644
+index 83a549d3b6..a4c5fe5ce5 100644
 --- a/src/calibre/ebooks/metadata/archive.py
 +++ b/src/calibre/ebooks/metadata/archive.py
-@@ -99,7 +99,7 @@ class ArchiveExtract(FileTypePlugin):
-     description = _('Extract common e-book formats from archive files '
-         '(ZIP/RAR/7z). Also try to autodetect if they are actually '
-         'CBZ/CBR/CB7 files.')
+@@ -127,7 +127,7 @@ class ArchiveExtract(FileTypePlugin):
+     name = 'Archive Extract'
+     author = 'Kovid Goyal'
+     description = _('Extract common e-book formats from archive files (ZIP/RAR/7z). Also try to autodetect if they are actually CBZ/CBR/CB7 files.')
 -    file_types = {'zip', 'rar', '7z'}
 +    file_types = {'zip', '7z'}
      supported_platforms = ['windows', 'osx', 'linux']
      on_import = True
+ 
diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 3366415baac9..89a6d8844292 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -40,11 +40,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "calibre";
-  version = "9.11.0";
+  version = "9.13.0";
 
   src = fetchurl {
     url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
-    hash = "sha256-UNQuOzLsURb2sd8JlTf0vsrza/7ez59YG3Q/Edi2yzY=";
+    hash = "sha256-ONfYjXq8vGLG/jV1SD+1STzpYtJhqXihpNtNWLxLN5M=";
   };
 
   patches =
@@ -57,12 +57,12 @@ stdenv.mkDerivation (finalAttrs: {
       (fetchpatch {
         name = "0001-only-plugin-update-${debian-tag}.patch";
         url = "https://github.com/debian-calibre/calibre/raw/refs/tags/debian/${debian-tag}/debian/patches/0001-only-plugin-update.patch";
-        hash = "sha256-/Hz8DSL1VC/wwQPOssM54MInLidfo7kJoR69yi2wAP4=";
+        hash = "sha256-2QhNf9CBxvoMiK9ZqBWnA/zdcIYpY+HGG0uguUZbinw=";
       })
       (fetchpatch {
         name = "0007-Hardening-Qt-code-${debian-tag}.patch";
         url = "https://github.com/debian-calibre/calibre/raw/refs/tags/debian/${debian-tag}/debian/patches/hardening/0007-Hardening-Qt-code.patch";
-        hash = "sha256-/xXkxFJNRnjH8RmXcotrPI6rZ+I1ENjikl1eLU0NEjQ=";
+        hash = "sha256-ItJalYmBhK4Qgz6QDGbPpBMaa6oGQetQvg5ie3oxFMM=";
       })
     ]
     ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
@@ -123,6 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
         dnspython
         faust-cchardet
         feedparser
+        feedparser-sgmllib
         html2text
         html5-parser
         lxml
