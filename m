From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mat2: 0.14.0 -> 0.15.0
Date: Wed, 05 Aug 2026 00:23:51 +0000
Message-ID: <549347.patch.639841c772cd@nixpkgs.nixlore.dev>
In-Reply-To: <549347@nixpkgs.nixlore.dev>
References: <549347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549347/commits/639841c772cd5bc657c4e3eb1e58f1677ea04a64
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jvoisin/mat2/compare/0.14.0...0.15.0

Changelog: https://github.com/jvoisin/mat2/blob/0.15.0/CHANGELOG.md
---
 .../python-modules/mat2/default.nix           | 21 ++-------------
 .../python-modules/mat2/paths.patch           | 26 ++++---------------
 2 files changed, 7 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index 05f2071a201e..aad433edbb19 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -4,8 +4,6 @@
   buildPythonPackage,
   pytestCheckHook,
   fetchFromGitHub,
-  fetchpatch,
-  fetchpatch2,
   replaceVars,
   exiftool,
   ffmpeg,
@@ -27,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "mat2";
-  version = "0.14.0";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jvoisin";
     repo = "mat2";
     tag = version;
-    hash = "sha256-JTt2/PuSxOXXHUuRP42y8jxw09mNMMz1piJM4ldnjq0=";
+    hash = "sha256-8i0ZGIy1yFPXk3WX5li4m9wZvSB6V4hX+D3rMGL4WLQ=";
   };
 
   patches = [
@@ -51,21 +49,6 @@ buildPythonPackage rec {
     ./executable-name.patch
     # hardcode path to mat2 executable
     ./tests.patch
-    (fetchpatch {
-      name = "fix-test_html.patch";
-      url = "https://github.com/jvoisin/mat2/commit/00b4f110711754496932c59d5af3c0b2ed694484.patch";
-      hash = "sha256-5h/nM1dK8HmYtoIBVGOvUegMFBpGxcfpn5O6QrjLi9M=";
-    })
-    # Loosen test_climat2 assertions split across terminal-width boundaries.
-    (fetchpatch2 {
-      url = "https://github.com/jvoisin/mat2/commit/690e01d475117a4e0c85f26154b26ef332f036be.patch?full_index=1";
-      hash = "sha256-pDbY3E6BPp20orDOx7zxhCdAB+nAdpddTYjPYHStVLc=";
-    })
-    # Fix test_climat2 under Python 3.14+ argparse usage formatting.
-    (fetchpatch2 {
-      url = "https://github.com/jvoisin/mat2/commit/05f34a17695be65b1ad9782911f87e000de8fc8b.patch?full_index=1";
-      hash = "sha256-rIaXocT+LKM2De5iBPIPoBdFbdd17TJJPyFrPzNAJF0=";
-    })
   ];
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/mat2/paths.patch b/pkgs/development/python-modules/mat2/paths.patch
index c2c156885c19..e29532fc27c1 100644
--- a/pkgs/development/python-modules/mat2/paths.patch
+++ b/pkgs/development/python-modules/mat2/paths.patch
@@ -1,5 +1,5 @@
 diff --git a/dolphin/mat2.desktop b/dolphin/mat2.desktop
-index 41c8de4..11df258 100644
+index 19d50c6..f26a9bb 100644
 --- a/dolphin/mat2.desktop
 +++ b/dolphin/mat2.desktop
 @@ -8,6 +8,6 @@ Type=Service
@@ -13,19 +13,10 @@ index 41c8de4..11df258 100644
 +Exec=@kdialog@ --yesno  "$( @mat2@ -s %F )" --title "Clean Metadata?" && @mat2@ %U
 +Exec[de]=@kdialog@ --yesno  "$( @mat2@ -s %F )" --title "Metadaten löschen?" && @mat2@ %U
 diff --git a/libmat2/exiftool.py b/libmat2/exiftool.py
-index 2b91ac2..5fcf6e5 100644
+index 5953318..7e5b3d5 100644
 --- a/libmat2/exiftool.py
 +++ b/libmat2/exiftool.py
-@@ -1,8 +1,6 @@
--import functools
- import json
- import logging
- import os
--import shutil
- import subprocess
- from typing import Union, Set, Dict
- 
-@@ -67,14 +65,5 @@ class ExiftoolParser(abstract.AbstractParser):
+@@ -56,14 +56,5 @@ class ExiftoolParser(abstract.AbstractParser):
              return False
          return True
  
@@ -42,17 +33,10 @@ index 2b91ac2..5fcf6e5 100644
 -    raise RuntimeError("Unable to find exiftool")
 +    return '@exiftool@'
 diff --git a/libmat2/video.py b/libmat2/video.py
-index 39059c5..82fe1e7 100644
+index 70a6e28..8f86ce0 100644
 --- a/libmat2/video.py
 +++ b/libmat2/video.py
-@@ -1,6 +1,4 @@
- import subprocess
--import functools
--import shutil
- import logging
- 
- from typing import Union, Dict
-@@ -135,10 +133,5 @@ class MP4Parser(AbstractFFmpegParser):
+@@ -128,10 +128,5 @@ class MP4Parser(AbstractFFmpegParser):
      }
  
  
